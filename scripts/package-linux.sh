#!/usr/bin/env bash
# Package the Linux build into a relocatable tarball with installer, desktop entry and icons.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
BIN="${1:-dist/antyam-linux}"
if [ ! -x "$BIN" ]; then
  echo "error: build $BIN first (blood build --release antyam.main -o dist/antyam-linux)" >&2
  exit 1
fi

NAME="Antyam-linux-$(uname -m)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
STAGE="$TMP/$NAME"
mkdir -p "$STAGE"
rm -rf "dist/$NAME"
cp "$BIN" "$STAGE/antyam"
cp packaging/linux/install.sh "$STAGE/install.sh"
cp packaging/linux/antyam.desktop "$STAGE/antyam.desktop"
cp assets/icon-256.png assets/icon-512.png "$STAGE/"
cp README.md LICENSE NOTICE.md "$STAGE/"
chmod +x "$STAGE/install.sh" "$STAGE/antyam"

TAR="dist/$NAME.tar.gz"
tar -C "$TMP" -czf "$TAR" "$NAME"
if command -v dpkg-deb >/dev/null 2>&1; then
  packaging/linux/build-deb.sh "$BIN" "$ROOT/dist" || echo "warn: .deb build failed" >&2
fi
echo "Built $TAR"
echo "Install: tar -xzf $TAR && ./$NAME/install.sh"
