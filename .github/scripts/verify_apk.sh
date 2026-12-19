#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "用法: $0 <apk-path> [expected-cert-sha256]" >&2
  exit 1
fi

APK_PATH="$1"
EXPECTED_CERT_SHA256="${2:-1e08a903aef9c3a721510b64ec764d01d3d094eb954161b62544ea8f187b5953}"
JAVA_BIN="${JAVA_BIN:-java}"
SIGNER_JAR="${SIGNER_JAR:-tools/uber-apk-signer.jar}"

if [ ! -s "$APK_PATH" ]; then
  echo "错误: APK 文件不存在或为空: ${APK_PATH}" >&2
  exit 1
fi

if [ ! -f "$SIGNER_JAR" ]; then
  echo "错误: 未找到签名校验工具: ${SIGNER_JAR}" >&2
  exit 1
fi

echo "==> 校验 zipalign 对齐、签名方案及证书 SHA-256..."
"$JAVA_BIN" -jar "$SIGNER_JAR" -y --verbose \
  --verifySha256 "$EXPECTED_CERT_SHA256" \
  -a "$APK_PATH"

find_aapt2() {
  if command -v aapt2 >/dev/null 2>&1; then
    command -v aapt2
    return 0
  fi

  local sdk_root found
  for sdk_root in "${ANDROID_HOME:-}" "${ANDROID_SDK_ROOT:-}" "/usr/local/lib/android/sdk" "${HOME}/Android/Sdk"; do
    if [ -n "$sdk_root" ] && [ -d "${sdk_root}/build-tools" ]; then
      found="$(find "${sdk_root}/build-tools" -maxdepth 2 -type f -name aapt2 2>/dev/null | sort -V | tail -n 1 || true)"
      if [ -n "$found" ]; then
        printf '%s\n' "$found"
        return 0
      fi
    fi
  done

  return 1
}

VERSION_CODE="unknown"
VERSION_NAME="unknown"

AAPT2_BIN="$(find_aapt2 || true)"
if [ -n "$AAPT2_BIN" ]; then
  echo "==> 使用 aapt2 校验清单与包信息 (${AAPT2_BIN})..."
  BADGING="$("$AAPT2_BIN" dump badging "$APK_PATH")"

  grep -q "package: name='net.oneplus.h2launcher'" <<<"$BADGING" || {
    echo "错误: 包名校验失败，未匹配 net.oneplus.h2launcher" >&2
    printf '%s\n' "$BADGING" | head -n 10 >&2
    exit 1
  }
  grep -qE "^(minSdkVersion|sdkVersion):'26'" <<<"$BADGING" || {
    echo "错误: minSdkVersion 校验失败，期望 26" >&2
    printf '%s\n' "$BADGING" | head -n 10 >&2
    exit 1
  }
  grep -q "targetSdkVersion:'26'" <<<"$BADGING" || {
    echo "错误: targetSdkVersion 校验失败，期望 26" >&2
    printf '%s\n' "$BADGING" | head -n 10 >&2
    exit 1
  }

  VERSION_CODE="$(printf '%s\n' "$BADGING" | sed -n "s/.*versionCode='\([^']*\)'.*/\1/p" | head -n 1)"
  VERSION_NAME="$(printf '%s\n' "$BADGING" | sed -n "s/.*versionName='\([^']*\)'.*/\1/p" | head -n 1)"
  VERSION_CODE="${VERSION_CODE:-unknown}"
  VERSION_NAME="${VERSION_NAME:-unknown}"

  # Launcher declares CATEGORY_HOME (not CATEGORY_LAUNCHER), so verify via xmltree
  XMLTREE="$("$AAPT2_BIN" dump xmltree "$APK_PATH" --file AndroidManifest.xml)"
  grep -q '"net.oneplus.h2launcher.Launcher"' <<<"$XMLTREE" || {
    echo "错误: AndroidManifest.xml 中未找到 net.oneplus.h2launcher.Launcher" >&2
    exit 1
  }
  grep -q '"android.intent.category.HOME"' <<<"$XMLTREE" || {
    echo "错误: AndroidManifest.xml 中未找到 android.intent.category.HOME" >&2
    exit 1
  }
else
  if [ "${CI:-false}" = "true" ]; then
    echo "错误: CI 环境中未找到 aapt2，无法校验 AndroidManifest.xml" >&2
    exit 1
  fi
  echo "警告: 本地未找到 aapt2，跳过清单校验（CI 环境将强制检查）"
fi

APK_SIZE_BYTES="$(wc -c < "$APK_PATH" | tr -d ' ')"
APK_SIZE_MB="$(awk -v b="$APK_SIZE_BYTES" 'BEGIN { printf "%.2f", b / 1048576 }')"
APK_SHA256="$(sha256sum "$APK_PATH" | awk '{print $1}')"

echo "=========================================================="
echo "✓ APK 校验通过"
echo "  文件:        ${APK_PATH}"
echo "  体积:        ${APK_SIZE_MB} MiB (${APK_SIZE_BYTES} bytes)"
echo "  SHA-256:     ${APK_SHA256}"
echo "  证书SHA-256: ${EXPECTED_CERT_SHA256}"
echo "  versionCode: ${VERSION_CODE}"
echo "  versionName: ${VERSION_NAME}"
echo "=========================================================="

if [ -n "${GITHUB_OUTPUT:-}" ]; then
  {
    echo "apk_size_bytes=${APK_SIZE_BYTES}"
    echo "apk_size_mb=${APK_SIZE_MB}"
    echo "apk_sha256=${APK_SHA256}"
    echo "version_code=${VERSION_CODE}"
    echo "version_name=${VERSION_NAME}"
  } >> "$GITHUB_OUTPUT"
fi
