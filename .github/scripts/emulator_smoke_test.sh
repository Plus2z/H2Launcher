#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "用法: $0 <apk-path> [output-dir]" >&2
  exit 1
fi

APK_PATH="$1"
OUT_DIR="${2:-smoke_artifacts}"
PKG="net.oneplus.h2launcher"
HOME_COMPONENT="${PKG}/${PKG}.Launcher"
LOGCAT_DUMPED=0

mkdir -p "$OUT_DIR"

dump_on_exit() {
  local rc=$?
  if [ "$LOGCAT_DUMPED" -eq 0 ]; then
    adb logcat -d > "${OUT_DIR}/logcat.txt" 2>/dev/null || true
    adb shell dumpsys activity top | head -n 80 > "${OUT_DIR}/top_activity.txt" 2>/dev/null || true
  fi
  exit "$rc"
}
trap dump_on_exit EXIT

if [ ! -s "$APK_PATH" ]; then
  echo "错误: APK 文件不存在或为空: ${APK_PATH}" >&2
  exit 1
fi

echo "==> 等待模拟器启动完成..."
adb wait-for-device
BOOT_OK=0
for _ in $(seq 1 60); do
  if [ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = "1" ]; then
    BOOT_OK=1
    break
  fi
  sleep 2
done

if [ "$BOOT_OK" -ne 1 ]; then
  echo "错误: 模拟器在 120 秒内未完成启动" >&2
  exit 1
fi

adb shell wm dismiss-keyguard || true
adb shell input keyevent 82 || true

echo "==> 安装 APK (绕过低 targetSdk 拦截)..."
adb install --bypass-low-target-sdk-block -r -d "$APK_PATH"

echo "==> 授予存储权限 (targetSdk 26)..."
adb shell pm grant "$PKG" android.permission.READ_EXTERNAL_STORAGE 2>/dev/null || true

echo "==> 清空 logcat 并冷启动桌面..."
adb logcat -c
START_OUT="$(adb shell am start -W -n "$HOME_COMPONENT" 2>&1)"
echo "$START_OUT"
if grep -qE '^Error:' <<<"$START_OUT"; then
  echo "错误: 启动 ${HOME_COMPONENT} 失败" >&2
  exit 1
fi

sleep 6

PID="$(adb shell pidof "$PKG" 2>/dev/null | tr -d '\r' || true)"
if [ -z "$PID" ]; then
  echo "错误: 冷启动 6 秒后未检测到进程 ${PKG}" >&2
  adb exec-out screencap -p > "${OUT_DIR}/01_home_failed.png" 2>/dev/null || true
  exit 1
fi
echo "主进程 PID: ${PID}"
adb exec-out screencap -p > "${OUT_DIR}/01_home.png"

WM_SIZE="$(adb shell wm size 2>/dev/null | tr -d '\r' || true)"
SIZE_STR="$(printf '%s\n' "$WM_SIZE" | awk -F': ' '/Override size:/{print $2; exit}' || true)"
if [ -z "$SIZE_STR" ]; then
  SIZE_STR="$(printf '%s\n' "$WM_SIZE" | awk -F': ' '/Physical size:/{print $2; exit}' || true)"
fi
WIDTH="$(printf '%s' "$SIZE_STR" | cut -dx -f1)"
HEIGHT="$(printf '%s' "$SIZE_STR" | cut -dx -f2)"
if ! [[ "$WIDTH" =~ ^[0-9]+$ && "$HEIGHT" =~ ^[0-9]+$ ]]; then
  WIDTH=1080
  HEIGHT=2400
fi
echo "模拟器分辨率: ${WIDTH}x${HEIGHT}"

X_RIGHT=$(( WIDTH * 85 / 100 ))
X_LEFT=$(( WIDTH * 15 / 100 ))
X_MID=$(( WIDTH / 2 ))
Y_MID=$(( HEIGHT / 2 ))
Y_LONG=$(( HEIGHT * 70 / 100 ))

echo "==> 向右滑动至副屏 (触发 BlurWallpaperOverlay / StackBlur)..."
adb shell input swipe "$X_RIGHT" "$Y_MID" "$X_LEFT" "$Y_MID" 300
sleep 2
adb exec-out screencap -p > "${OUT_DIR}/02_page1_blur.png"

echo "==> 滑回主屏..."
adb shell input swipe "$X_LEFT" "$Y_MID" "$X_RIGHT" "$Y_MID" 300
sleep 2

echo "==> 长按空白区域打开概览/编辑模式..."
adb shell input swipe "$X_MID" "$Y_LONG" "$X_MID" "$Y_LONG" 1000
sleep 2
adb exec-out screencap -p > "${OUT_DIR}/03_overview.png"

echo "==> 按返回键回到主屏..."
adb shell input keyevent 4
sleep 2
adb exec-out screencap -p > "${OUT_DIR}/04_after_back.png"

PID_AFTER="$(adb shell pidof "$PKG" 2>/dev/null | tr -d '\r' || true)"
if [ -z "$PID_AFTER" ]; then
  echo "错误: 交互冒烟测试结束后进程 ${PKG} 已退出" >&2
  exit 1
fi
echo "交互完成后主进程仍存活 (PID: ${PID_AFTER})"

echo "==> 导出 logcat 与顶层 Activity 信息..."
adb logcat -d > "${OUT_DIR}/logcat.txt"
adb shell dumpsys activity top | head -n 80 > "${OUT_DIR}/top_activity.txt" || true
LOGCAT_DUMPED=1

echo "==> 扫描 ${PKG} 崩溃与 ANR..."
python3 - "$OUT_DIR/logcat.txt" "$OUT_DIR/crash_report.txt" "$PKG" <<'PYEOF'
import re
import sys

log_path, report_path, pkg = sys.argv[1:4]
pkg_pat = re.escape(pkg)
process_re = re.compile(rf"Process:\s*{pkg_pat}(?::|\b)")
anr_re = re.compile(rf"ANR in\s+{pkg_pat}(?::|\b)")
runtime_err_re = re.compile(rf"(?:^|\s)E[\s/]+AndroidRuntime.*{pkg_pat}(?::|\b)")

with open(log_path, "r", encoding="utf-8", errors="replace") as f:
    lines = f.readlines()

findings = []
i = 0
n = len(lines)
while i < n:
    line = lines[i]
    if "FATAL EXCEPTION" in line:
        window = lines[i : min(n, i + 6)]
        if any(process_re.search(w) for w in window):
            end = min(n, i + 40)
            block = "".join(lines[i:end]).rstrip()
            findings.append(f"[Line {i + 1}] FATAL EXCEPTION for {pkg}:\n{block}")
            i += 6
            continue
    if anr_re.search(line):
        end = min(n, i + 20)
        block = "".join(lines[i:end]).rstrip()
        findings.append(f"[Line {i + 1}] ANR for {pkg}:\n{block}")
        i += 1
        continue
    if runtime_err_re.search(line):
        findings.append(f"[Line {i + 1}] AndroidRuntime fatal line: {line.rstrip()}")
    i += 1

with open(report_path, "w", encoding="utf-8") as out:
    if findings:
        out.write(f"Detected {len(findings)} fatal issue(s) for {pkg}:\n\n")
        out.write("\n\n---\n\n".join(findings) + "\n")
        print(f"错误: 检测到 {len(findings)} 处与 {pkg} 相关的崩溃/ANR，详见 {report_path}", file=sys.stderr)
        print("\n\n---\n\n".join(findings), file=sys.stderr)
        sys.exit(1)
    else:
        out.write(f"OK: No FATAL EXCEPTION or ANR detected for {pkg}.\n")
        print(f"✓ 未检测到与 {pkg} 相关的崩溃或 ANR。")
PYEOF
