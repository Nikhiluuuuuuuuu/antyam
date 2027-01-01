#!/usr/bin/env bash
# Package the Linux build into a relocatable tarball with installer, desktop entry and icons.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
BIN="${1:-dist/ghostty-linux}"
if [ ! -x "$BIN" ]; then
  echo "error: build $BIN first (blood build --release ghostty.main -o dist/ghostty-linux)" >&2
  exit 1
fi

STAGE="dist/Ghostty-Blood-linux-$(uname -m)"
rm -rf "$STAGE"
mkdir -p "$STAGE"
cp "$BIN" "$STAGE/ghostty"
cp packaging/linux/install.sh "$STAGE/install.sh"
cp packaging/linux/ghostty-blood.desktop "$STAGE/ghostty-blood.desktop"
cp assets/icon-256.png assets/icon-512.png "$STAGE/"
cp README.md LICENSE NOTICE.md "$STAGE/"
chmod +x "$STAGE/install.sh" "$STAGE/ghostty"

TAR="dist/Ghostty-Blood-linux-$(uname -m).tar.gz"
tar -C dist -czf "$TAR" "Ghostty-Blood-linux-$(uname -m)"
echo "Built $TAR"
echo "Install: tar -xzf $TAR && ./${STAGE#dist/}/install.sh"
