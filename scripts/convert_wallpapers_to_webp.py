#!/usr/bin/env python3
"""Repeatable wallpaper WebP conversion and payload-audit script for H2Launcher.

Converts bundled wallpaper JPEGs and PNGs in apk_decoded/res/drawable-nodpi-v4/
to WebP with all Photoshop/Adobe/XMP/EXIF/ICC metadata stripped:
  - Opaque JPEGs and PNGs -> lossy WebP (default quality=85, method=6)
  - Transparent PNGs      -> lossless WebP (lossless=True, exact RGBA/alpha)

Also audits dimensions, alpha preservation, metadata removal, resource ID
coverage, apktool.yml doNotCompress configuration, and total payload budget.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import struct
import sys
import xml.etree.ElementTree as ET
from pathlib import Path
from typing import Any

from PIL import Image, ImageOps

DEFAULT_REPO_ROOT = Path(__file__).resolve().parent.parent
WALLPAPER_DIR_REL = Path("apk_decoded/res/drawable-nodpi-v4")
APKTOOL_YML_REL = Path("apk_decoded/apktool.yml")
PUBLIC_XML_REL = Path("apk_decoded/res/values/public.xml")
ARRAYS_XML_REL = Path("apk_decoded/res/values-nodpi-v4/arrays.xml")
DRAWABLES_XML_REL = Path("apk_decoded/res/values-nodpi-v4/drawables.xml")

EXPECTED_WALLPAPER_COUNT = 137
REQUIRED_FALLBACK_DRAWABLE = "wallpaper_0"
EXPECTED_TRANSPARENT_WALLPAPERS = {
    "wallpaper_16859_10_land",
    "wallpaper_16859_11_land",
}
FORBIDDEN_WEBP_CHUNKS = {b"EXIF", b"XMP ", b"ICCP"}
FORBIDDEN_METADATA_MARKERS = (
    b"Photoshop",
    b"http://ns.adobe.com/xap",
    b"Adobe_CM",
    b"Exif\x00\x00",
    b"ns.adobe.com",
)


def list_wallpaper_files(wallpaper_dir: Path) -> list[Path]:
    return sorted(
        p for p in wallpaper_dir.iterdir()
        if p.is_file() and p.name.startswith("wallpaper_")
    )


def has_transparent_pixels(img: Image.Image) -> bool:
    if img.mode in ("RGBA", "LA", "PA") or "transparency" in img.info:
        alpha = img.convert("RGBA").getchannel("A")
        min_alpha, _ = alpha.getextrema()
        return min_alpha < 255
    return False


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def parse_webp_chunks(path: Path) -> list[bytes]:
    raw = path.read_bytes()
    if len(raw) < 12 or raw[:4] != b"RIFF" or raw[8:12] != b"WEBP":
        raise ValueError(f"{path.name}: not a valid RIFF/WEBP file")
    chunks: list[bytes] = []
    offset = 12
    while offset + 8 <= len(raw):
        fourcc = raw[offset : offset + 4]
        chunk_size = struct.unpack_from("<I", raw, offset + 4)[0]
        chunks.append(fourcc)
        offset += 8 + chunk_size + (chunk_size & 1)
    return chunks


def check_no_metadata(path: Path) -> list[str]:
    errors: list[str] = []
    chunks = parse_webp_chunks(path)
    bad_chunks = [c.decode("ascii", errors="replace") for c in chunks if c in FORBIDDEN_WEBP_CHUNKS]
    if bad_chunks:
        errors.append(f"{path.name}: forbidden WebP metadata chunk(s): {bad_chunks}")

    raw = path.read_bytes()
    for marker in FORBIDDEN_METADATA_MARKERS:
        if marker in raw:
            errors.append(f"{path.name}: forbidden metadata marker found: {marker!r}")

    with Image.open(path) as img:
        for key in ("exif", "xmp", "icc_profile", "photoshop", "adobe"):
            if key in img.info:
                errors.append(f"{path.name}: Pillow info contains forbidden metadata key '{key}'")
    return errors


def build_manifest(wallpaper_dir: Path) -> dict[str, Any]:
    entries: dict[str, Any] = {}
    for path in list_wallpaper_files(wallpaper_dir):
        with Image.open(path) as raw_img:
            img = ImageOps.exif_transpose(raw_img)
            transparent = has_transparent_pixels(img)
            entry: dict[str, Any] = {
                "filename": path.name,
                "format": raw_img.format,
                "width": img.width,
                "height": img.height,
                "size_bytes": path.stat().st_size,
                "transparent": transparent,
            }
            if transparent:
                rgba = img.convert("RGBA")
                entry["alpha_sha256"] = sha256_bytes(rgba.getchannel("A").tobytes())
                entry["rgba_sha256"] = sha256_bytes(rgba.tobytes())
            entries[path.stem] = entry
    return {
        "count": len(entries),
        "total_bytes": sum(e["size_bytes"] for e in entries.values()),
        "wallpapers": entries,
    }


def convert_wallpapers(
    repo_root: Path,
    quality: int = 85,
    method: int = 6,
) -> int:
    if not (82 <= quality <= 85):
        print(
            f"Warning: quality={quality} is outside the recommended 82..85 range.",
            file=sys.stderr,
        )

    wallpaper_dir = repo_root / WALLPAPER_DIR_REL
    files = list_wallpaper_files(wallpaper_dir)
    if not files:
        print(f"ERROR: No wallpaper_* files found in {wallpaper_dir}", file=sys.stderr)
        return 1

    converted_lossy = 0
    converted_lossless = 0
    already_webp = 0
    total_before = 0
    total_after = 0

    for src in files:
        src_size = src.stat().st_size
        total_before += src_size
        suffix = src.suffix.lower()

        if suffix == ".webp":
            already_webp += 1
            total_after += src_size
            continue

        if suffix not in (".jpg", ".jpeg", ".png"):
            print(f"ERROR: Unexpected wallpaper extension: {src.name}", file=sys.stderr)
            return 1

        dst = src.with_suffix(".webp")
        tmp_dst = src.with_suffix(".webp.tmp")

        with Image.open(src) as raw_img:
            img = ImageOps.exif_transpose(raw_img)
            orig_size = img.size
            transparent = has_transparent_pixels(img)

            if transparent:
                rgba_orig = img.convert("RGBA")
                rgba_orig_bytes = rgba_orig.tobytes()
                rgba_orig.save(
                    tmp_dst,
                    format="WEBP",
                    lossless=True,
                    quality=100,
                    method=method,
                )
            else:
                rgb_img = img.convert("RGB")
                rgb_img.save(
                    tmp_dst,
                    format="WEBP",
                    lossless=False,
                    quality=quality,
                    method=method,
                )

        # Verify written WebP before replacing source file
        meta_errors = check_no_metadata(tmp_dst)
        if meta_errors:
            tmp_dst.unlink(missing_ok=True)
            for err in meta_errors:
                print(f"ERROR: {err}", file=sys.stderr)
            return 1

        with Image.open(tmp_dst) as check_img:
            if check_img.size != orig_size:
                tmp_dst.unlink(missing_ok=True)
                print(
                    f"ERROR: Dimension mismatch for {src.name}: {orig_size} != {check_img.size}",
                    file=sys.stderr,
                )
                return 1
            if transparent:
                if check_img.convert("RGBA").tobytes() != rgba_orig_bytes:
                    tmp_dst.unlink(missing_ok=True)
                    print(
                        f"ERROR: Lossless RGBA/alpha mismatch for {src.name}",
                        file=sys.stderr,
                    )
                    return 1

        tmp_dst.replace(dst)
        src.unlink()

        dst_size = dst.stat().st_size
        total_after += dst_size
        if transparent:
            converted_lossless += 1
        else:
            converted_lossy += 1

    before_mib = total_before / (1024 * 1024)
    after_mib = total_after / (1024 * 1024)
    savings_pct = (1.0 - (total_after / total_before)) * 100.0 if total_before else 0.0
    print(
        f"Converted {converted_lossy} opaque -> lossy WebP (q={quality}) and "
        f"{converted_lossless} transparent -> lossless WebP "
        f"({already_webp} already WebP)."
    )
    print(
        f"Payload: {before_mib:.2f} MiB ({total_before:,} B) -> "
        f"{after_mib:.2f} MiB ({total_after:,} B) [{savings_pct:.2f}% savings]"
    )
    return 0


def parse_apktool_do_not_compress(apktool_yml: Path) -> list[str]:
    entries: list[str] = []
    in_section = False
    for line in apktool_yml.read_text(encoding="utf-8").splitlines():
        if re.match(r"^doNotCompress\s*:", line):
            in_section = True
            continue
        if in_section:
            m = re.match(r"^\s*-\s*(.+?)\s*$", line)
            if m:
                entries.append(m.group(1).strip("'\""))
            elif line.strip() and not line.startswith(" "):
                break
    return entries


def collect_referenced_wallpapers(repo_root: Path) -> set[str]:
    refs: set[str] = {REQUIRED_FALLBACK_DRAWABLE}

    arrays_xml = repo_root / ARRAYS_XML_REL
    if arrays_xml.exists():
        root = ET.parse(arrays_xml).getroot()
        for item in root.findall(".//item"):
            text = (item.text or "").strip()
            if text.startswith("wallpaper_"):
                refs.add(text)
            elif text.startswith("@drawable/wallpaper_"):
                refs.add(text.split("/", 1)[1])

    drawables_xml = repo_root / DRAWABLES_XML_REL
    if drawables_xml.exists():
        root = ET.parse(drawables_xml).getroot()
        for elem in root.findall(".//drawable"):
            text = (elem.text or "").strip()
            if text.startswith("@drawable/wallpaper_"):
                refs.add(text.split("/", 1)[1])

    return refs


def parse_public_xml_drawables(public_xml: Path) -> dict[str, str]:
    root = ET.parse(public_xml).getroot()
    return {
        elem.attrib["name"]: elem.attrib["id"]
        for elem in root.findall("public")
        if elem.attrib.get("type") == "drawable"
    }


def audit_wallpapers(
    repo_root: Path,
    max_mib: float = 17.0,
    manifest_path: Path | None = None,
) -> int:
    wallpaper_dir = repo_root / WALLPAPER_DIR_REL
    apktool_yml = repo_root / APKTOOL_YML_REL
    public_xml = repo_root / PUBLIC_XML_REL

    errors: list[str] = []
    files = list_wallpaper_files(wallpaper_dir)
    stems = {p.stem: p for p in files}

    if len(files) != EXPECTED_WALLPAPER_COUNT:
        errors.append(
            f"Expected {EXPECTED_WALLPAPER_COUNT} wallpaper_* files, found {len(files)}"
        )

    non_webp = [p.name for p in files if p.suffix.lower() != ".webp"]
    if non_webp:
        errors.append(f"Found {len(non_webp)} non-WebP wallpaper files: {non_webp[:10]}")

    # Check apktool.yml doNotCompress
    if not apktool_yml.exists():
        errors.append(f"Missing {apktool_yml}")
    else:
        dnc = parse_apktool_do_not_compress(apktool_yml)
        if "webp" not in dnc:
            errors.append("apk_decoded/apktool.yml does not list 'webp' under doNotCompress")

    # Check public.xml, arrays.xml, drawables.xml, and wallpaper_0 fallback
    public_drawables = parse_public_xml_drawables(public_xml)
    if public_drawables.get(REQUIRED_FALLBACK_DRAWABLE) != "0x7f0201d7":
        errors.append(
            f"Expected {REQUIRED_FALLBACK_DRAWABLE} ID 0x7f0201d7 in public.xml, "
            f"got {public_drawables.get(REQUIRED_FALLBACK_DRAWABLE)}"
        )

    referenced = collect_referenced_wallpapers(repo_root)
    missing_refs = sorted(r for r in referenced if r not in stems)
    if missing_refs:
        errors.append(f"Referenced wallpapers missing from drawable-nodpi-v4: {missing_refs}")

    missing_public = sorted(s for s in stems if s not in public_drawables)
    if missing_public:
        errors.append(f"Wallpaper files missing from public.xml: {missing_public}")

    # Load baseline manifest if provided
    baseline: dict[str, Any] | None = None
    if manifest_path is not None:
        baseline = json.loads(manifest_path.read_text(encoding="utf-8")).get("wallpapers", {})

    total_bytes = 0
    lossy_count = 0
    lossless_count = 0
    transparent_found: set[str] = set()

    for path in files:
        total_bytes += path.stat().st_size
        if path.suffix.lower() != ".webp":
            continue

        try:
            chunks = parse_webp_chunks(path)
        except ValueError as exc:
            errors.append(str(exc))
            continue

        errors.extend(check_no_metadata(path))

        is_lossless = b"VP8L" in chunks
        if is_lossless:
            lossless_count += 1
        elif b"VP8 " in chunks:
            lossy_count += 1
        else:
            errors.append(f"{path.name}: unexpected WebP chunk layout {chunks}")

        with Image.open(path) as img:
            img.load()
            transparent = has_transparent_pixels(img)
            if transparent:
                transparent_found.add(path.stem)
                if not is_lossless:
                    errors.append(f"{path.name}: transparent wallpaper is not lossless WebP")

            if baseline is not None:
                ref = baseline.get(path.stem)
                if ref is None:
                    errors.append(f"{path.name}: not present in baseline manifest")
                else:
                    if (img.width, img.height) != (ref["width"], ref["height"]):
                        errors.append(
                            f"{path.name}: dimension drift "
                            f"{(ref['width'], ref['height'])} -> {(img.width, img.height)}"
                        )
                    if ref.get("transparent"):
                        rgba = img.convert("RGBA")
                        alpha_hash = sha256_bytes(rgba.getchannel("A").tobytes())
                        rgba_hash = sha256_bytes(rgba.tobytes())
                        if alpha_hash != ref["alpha_sha256"]:
                            errors.append(f"{path.name}: alpha channel hash mismatch")
                        if rgba_hash != ref["rgba_sha256"]:
                            errors.append(f"{path.name}: RGBA pixel hash mismatch")

    if transparent_found != EXPECTED_TRANSPARENT_WALLPAPERS:
        errors.append(
            f"Transparent wallpaper set mismatch: found {sorted(transparent_found)}, "
            f"expected {sorted(EXPECTED_TRANSPARENT_WALLPAPERS)}"
        )

    total_mib = total_bytes / (1024 * 1024)
    if total_mib > max_mib:
        errors.append(
            f"Total wallpaper payload {total_mib:.2f} MiB exceeds budget {max_mib:.2f} MiB"
        )

    print("=== Wallpaper WebP Payload Audit ===")
    print(f"Directory:        {wallpaper_dir}")
    print(f"Wallpaper count:  {len(files)} (lossy={lossy_count}, lossless={lossless_count})")
    print(f"Transparent:      {sorted(transparent_found)}")
    print(f"Total size:       {total_mib:.2f} MiB ({total_bytes:,} bytes) [budget <= {max_mib:.2f} MiB]")
    print(f"public.xml check: {len(stems)}/{len(stems) - len(missing_public)} matched")
    if baseline is not None:
        print(f"Baseline verify:  checked {len(baseline)} entries from {manifest_path}")

    if errors:
        print(f"\nFAILED with {len(errors)} error(s):", file=sys.stderr)
        for err in errors:
            print(f"  - {err}", file=sys.stderr)
        return 1

    print("STATUS: PASS")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Convert bundled H2Launcher wallpapers to WebP and audit payload constraints."
    )
    parser.add_argument(
        "--repo-root",
        type=Path,
        default=DEFAULT_REPO_ROOT,
        help="Path to H2Launcher repository root (default: parent of scripts/).",
    )
    parser.add_argument(
        "--save-manifest",
        type=Path,
        help="Save a JSON manifest of current wallpaper dimensions, sizes, and alpha hashes.",
    )
    parser.add_argument(
        "--convert",
        action="store_true",
        help="Convert JPEG/PNG wallpapers in drawable-nodpi-v4/ to WebP.",
    )
    parser.add_argument(
        "--quality",
        type=int,
        default=85,
        help="Lossy WebP quality for opaque wallpapers (default: 85).",
    )
    parser.add_argument(
        "--method",
        type=int,
        default=6,
        help="WebP compression method 0..6 (default: 6).",
    )
    parser.add_argument(
        "--audit",
        action="store_true",
        help="Audit WebP wallpapers, metadata, alpha channels, apktool.yml, and byte budget.",
    )
    parser.add_argument(
        "--verify-manifest",
        type=Path,
        help="Baseline manifest JSON to compare dimensions and alpha hashes against during --audit.",
    )
    parser.add_argument(
        "--max-mib",
        type=float,
        default=17.0,
        help="Maximum allowed total wallpaper payload in MiB (default: 17.0).",
    )

    args = parser.parse_args()
    if not (args.save_manifest or args.convert or args.audit):
        parser.print_help()
        return 2

    if args.save_manifest:
        manifest = build_manifest(args.repo_root / WALLPAPER_DIR_REL)
        args.save_manifest.parent.mkdir(parents=True, exist_ok=True)
        args.save_manifest.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
        print(
            f"Saved manifest ({manifest['count']} wallpapers, "
            f"{manifest['total_bytes'] / (1024 * 1024):.2f} MiB) to {args.save_manifest}"
        )

    if args.convert:
        rc = convert_wallpapers(args.repo_root, quality=args.quality, method=args.method)
        if rc != 0:
            return rc

    if args.audit:
        rc = audit_wallpapers(
            args.repo_root,
            max_mib=args.max_mib,
            manifest_path=args.verify_manifest,
        )
        if rc != 0:
            return rc

    return 0


if __name__ == "__main__":
    sys.exit(main())
