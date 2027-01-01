#!/usr/bin/env bash
# Build Antyam on macOS and package it as an .app bundle, zip, .pkg installer and .dmg disk image.
# Requires: macOS with Xcode command line tools and the Blood toolchain on PATH.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "error: scripts/build-macos.sh must run on macOS" >&2
  exit 1
fi

VERSION="0.1.0"
mkdir -p dist
echo "== blood check =="
blood check
echo "== release build (macOS) =="
blood build --release --opt s --lto thin antyam.main -o dist/antyam-macos

APP="dist/Antyam.app"
rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp dist/antyam-macos "$APP/Contents/MacOS/antyam"
chmod +x "$APP/Contents/MacOS/antyam"
cp packaging/macos/Info.plist "$APP/Contents/Info.plist"
cp assets/antyam.icns "$APP/Contents/Resources/antyam.icns"
# Ad-hoc sign so Gatekeeper/local execution is happy on the build machine.
codesign --force --deep --sign - "$APP" >/dev/null 2>&1 || \
  echo "warn: codesign unavailable; app is unsigned" >&2

rm -f "dist/Antyam-macOS.zip"
ditto -c -k --keepParent "$APP" "dist/Antyam-macOS.zip"
cp dist/antyam-macos "dist/Antyam-macos-arm64"

# Installer package (.pkg) and disk image (.dmg)
rm -f "dist/Antyam-${VERSION}.pkg" "dist/Antyam-${VERSION}.dmg"
pkgbuild --component "$APP" --install-location /Applications \
  --identifier org.antyam.app --version "$VERSION" "dist/Antyam-${VERSION}.pkg" >/dev/null 2>&1 || \
  echo "warn: pkgbuild failed; skipping .pkg" >&2

STAGE="dist/dmg-stage"
rm -rf "$STAGE"
mkdir -p "$STAGE"
cp -R "$APP" "$STAGE/Antyam.app"
ln -s /Applications "$STAGE/Applications"
hdiutil create -volname "Antyam ${VERSION}" -srcfolder "$STAGE" -ov -format UDZO \
  "dist/Antyam-${VERSION}.dmg" >/dev/null 2>&1 || echo "warn: hdiutil failed; skipping .dmg" >&2
rm -rf "$STAGE"

echo "Built $APP"
echo "Built dist/Antyam-macOS.zip, dist/Antyam-${VERSION}.pkg, dist/Antyam-${VERSION}.dmg"
