#!/bin/sh
# Full local verification: type-check, 192-test suite, CLI conformance, release build,
# headless screenshots (renderer demo + real PTY command), and optional Windows artifact check.
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"
if [ -z "${BLOOD_CC:-}" ] && [ -x "$HOME/.local/wgpu-native/bin/wgpu-clang" ]; then
  BLOOD_CC="$HOME/.local/wgpu-native/bin/wgpu-clang"
  export BLOOD_CC
fi

echo "== blood check =="
blood check

echo "== blood test =="
blood test

echo "== release build (host) =="
mkdir -p dist/screenshots
blood build --release --opt s --lto thin antyam.main -o dist/antyam-linux
ANTYAM_BIN="$ROOT/dist/antyam-linux" scripts/conformance.sh

echo "== headless screenshots =="
BIN="$ROOT/dist/antyam-linux"
for mode in terminal settings about palette splits inspector profiles connections snippets features sidebar; do
  "$BIN" --demo --headless-mode "$mode" --screenshot "dist/screenshots/demo-$mode.png" >/dev/null 2>&1 || \
    echo "warn: screenshot $mode failed (needs a wgpu/Vulkan adapter)" >&2
done
"$BIN" --cmd "printf 'Antyam PTY check\\n'; printf '  shell: %s\\n' \"\$0\"" \
  --cols 72 --rows 12 --screenshot dist/screenshots/pty-check.png >/dev/null 2>&1 || \
  echo "warn: PTY screenshot failed" >&2
printf 'theme = "Kanagawabones"\n' > dist/screenshots/ghostty-theme.toml
"$BIN" --demo --config dist/screenshots/ghostty-theme.toml \
  --screenshot dist/screenshots/demo-ghostty-theme.png >/dev/null 2>&1 || \
  echo "warn: Ghostty-theme screenshot failed" >&2
ls -l dist/screenshots 2>/dev/null || true

OBJDUMP=$(command -v llvm-objdump || command -v llvm-objdump-21 || true)
if [ -z "$OBJDUMP" ] && [ -x /usr/lib/llvm-21/bin/llvm-objdump ]; then OBJDUMP=/usr/lib/llvm-21/bin/llvm-objdump; fi
if [ -f dist/antyam-windows-x64.exe ] && [ -n "$OBJDUMP" ]; then
  echo "== Windows PE =="
  "$OBJDUMP" -f dist/antyam-windows-x64.exe | sed -n '1,4p'
  "$OBJDUMP" -p dist/antyam-windows-x64.exe | grep -E "Subsystem|DLL Name" | head -16 || true
fi

echo "verify: ok"
