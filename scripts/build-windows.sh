#!/bin/sh
# Build the Windows x86-64 GUI executable from Linux with BLOOD_CC=tools/win-clang.
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"

if [ ! -x "$ROOT/tools/win-clang" ] || [ ! -d /usr/local/include/xwin/crt/include ]; then
  "$ROOT/scripts/setup-windows-cross.sh"
fi
mkdir -p dist

echo "Building antyam.main -> dist/antyam-windows-x64.exe (x86_64-pc-windows-msvc, release)..."
BLOOD_CC="$ROOT/tools/win-clang" blood build --release --opt s --lto thin antyam.main \
  --target x86_64-pc-windows-msvc -o dist/antyam-windows-x64.exe

OBJDUMP=$(command -v llvm-objdump || command -v llvm-objdump-21 || true)
if [ -n "$OBJDUMP" ]; then
  "$OBJDUMP" -f dist/antyam-windows-x64.exe | sed -n '1,5p'
  "$OBJDUMP" -p dist/antyam-windows-x64.exe | grep -E "Subsystem|DLL Name" | head -20 || true
fi
ls -l dist/antyam-windows-x64.exe
