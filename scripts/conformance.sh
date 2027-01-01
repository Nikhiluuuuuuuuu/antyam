#!/bin/sh
# Conformance gate: replay the VT corpus and check the Ghostty-compatible CLI surface.
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"
if [ -z "${BLOOD_CC:-}" ] && [ -x "$HOME/.local/wgpu-native/bin/wgpu-clang" ]; then
  BLOOD_CC="$HOME/.local/wgpu-native/bin/wgpu-clang"
  export BLOOD_CC
fi

echo "== VT conformance corpus =="
blood test -k "conformance:"

BIN="${ANTYAM_BIN:-dist/antyam-linux}"
if [ ! -x "$BIN" ]; then
  echo "== building $BIN =="
  blood build --release --opt s --lto thin antyam.main -o "$BIN"
fi

fail=0
check() {
  desc="$1"; shift
  if "$@" >/dev/null 2>&1; then
    echo "ok   $desc"
  else
    echo "FAIL $desc"
    fail=1
  fi
}

THEMES=$("$BIN" +list-themes --plain | wc -l | tr -d ' ')
DARK=$("$BIN" +list-themes --plain --dark | wc -l | tr -d ' ')
LIGHT=$("$BIN" +list-themes --plain --light | wc -l | tr -d ' ')
echo "themes: total=$THEMES dark=$DARK light=$LIGHT"
[ "$THEMES" = "1340" ] || { echo "FAIL expected 1340 themes"; fail=1; }
[ $((DARK + LIGHT)) = "$THEMES" ] || { echo "FAIL dark+light != total"; fail=1; }

check "+version banner" sh -c "'$BIN' +version | grep -q '^Antyam 0.1.0$'"
check "+list-actions includes Ghostty names" sh -c "'$BIN' +list-actions | grep -q 'toggle_quick_terminal'"
check "+list-keybinds emits keybind lines" sh -c "'$BIN' +list-keybinds | grep -q '^keybind = '"
check "+list-colors Ghostty theme" sh -c "'$BIN' +list-colors --plain Kanagawabones | grep -q '^background = #1f1f28$'"
check "+show-config --default has quick terminal keys" sh -c "'$BIN' +show-config --default | grep -q '^quick_terminal_position = \"top\"$'"

OBJDUMP=$(command -v llvm-objdump || command -v llvm-objdump-21 || true)
if [ -z "$OBJDUMP" ] && [ -x /usr/lib/llvm-21/bin/llvm-objdump ]; then
  OBJDUMP=/usr/lib/llvm-21/bin/llvm-objdump
fi
if [ -f dist/antyam-windows-x64.exe ] && [ -n "$OBJDUMP" ]; then
  check "Windows PE is x86-64" sh -c "'$OBJDUMP' -f dist/antyam-windows-x64.exe | grep -q 'coff-x86-64'"
  check "Windows PE subsystem is GUI" sh -c "'$OBJDUMP' -p dist/antyam-windows-x64.exe | grep -q 'Subsystem.*Windows GUI'"
  check "Windows PE imports Direct3D 12 + DirectWrite" sh -c "'$OBJDUMP' -p dist/antyam-windows-x64.exe | grep -q 'd3d12.dll' && '$OBJDUMP' -p dist/antyam-windows-x64.exe | grep -q 'DWrite.dll'"
fi

[ "$fail" = "0" ] && echo "conformance: ok" || { echo "conformance: FAILED"; exit 1; }
