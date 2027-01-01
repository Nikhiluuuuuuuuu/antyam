#!/usr/bin/env bash
# Build Ghostty Blood on macOS and package it as a .app bundle + zip.
# Requires: macOS with Xcode command line tools and the Blood toolchain on PATH.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "error: scripts/build-macos.sh must run on macOS" >&2
  exit 1
fi

mkdir -p dist
echo "== blood check =="
blood check
echo "== release build (macOS) =="
blood build --release ghostty.main -o dist/ghostty-macos

APP="dist/Ghostty Blood.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp dist/ghostty-macos "$APP/Contents/MacOS/ghostty-blood"
chmod +x "$APP/Contents/MacOS/ghostty-blood"
cp packaging/macos/Info.plist "$APP/Contents/Info.plist"
cp assets/ghostty.icns "$APP/Contents/Resources/ghostty.icns"
# Ad-hoc sign so Gatekeeper/local execution is happy on the build machine.
codesign --force --deep --sign - "$APP" >/dev/null 2>&1 || \
  echo "warn: codesign unavailable; app is unsigned" >&2

rm -f "dist/Ghostty-Blood-macOS.zip"
ditto -c -k --keepParent "$APP" "dist/Ghostty-Blood-macOS.zip"
echo "Built $APP"
echo "Built dist/Ghostty-Blood-macOS.zip"
