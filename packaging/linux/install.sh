#!/usr/bin/env bash
# Ghostty Blood — per-user Linux installer.
# Usage:
#   packaging/linux/install.sh                 # install from dist/ghostty-linux
#   packaging/linux/install.sh <binary>        # install a specific binary
#   packaging/linux/install.sh --uninstall     # remove the per-user install
# Environment:
#   PREFIX  install prefix (default: $HOME/.local)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -d "$SCRIPT_DIR/../packaging/linux" ]; then
  ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
  SRC_DEFAULT="$ROOT/dist/ghostty-linux"
  ASSET_REF="$ROOT/assets"
  DESKTOP_REF="$ROOT/packaging/linux/ghostty-blood.desktop"
else
  # Release tarball layout: binary, icons and desktop file sit next to install.sh.
  ROOT="$SCRIPT_DIR"
  SRC_DEFAULT="$SCRIPT_DIR/ghostty"
  ASSET_REF="$SCRIPT_DIR"
  DESKTOP_REF="$SCRIPT_DIR/ghostty-blood.desktop"
fi
PREFIX="${PREFIX:-$HOME/.local}"
BIN_DIR="$PREFIX/bin"
APP_DIR="$PREFIX/share/applications"
ICON_DIR="$PREFIX/share/icons/hicolor"

if [ "${1:-}" = "--uninstall" ]; then
  rm -f "$BIN_DIR/ghostty" "$APP_DIR/ghostty-blood.desktop" \
        "$ICON_DIR/256x256/apps/ghostty-blood.png" \
        "$ICON_DIR/512x512/apps/ghostty-blood.png"
  command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APP_DIR" >/dev/null 2>&1 || true
  echo "Removed Ghostty Blood from $PREFIX"
  exit 0
fi

SRC="${1:-$SRC_DEFAULT}"
if [ ! -x "$SRC" ]; then
  echo "error: binary not found or not executable: $SRC" >&2
  echo "Build it first:  BLOOD_CC=\"$HOME/.local/wgpu-native/bin/wgpu-clang\" blood build --release ghostty.main -o dist/ghostty-linux" >&2
  exit 1
fi

install -Dm755 "$SRC" "$BIN_DIR/ghostty"
install -Dm644 "$ASSET_REF/icon-256.png" "$ICON_DIR/256x256/apps/ghostty-blood.png"
install -Dm644 "$ASSET_REF/icon-512.png" "$ICON_DIR/512x512/apps/ghostty-blood.png"
install -Dm644 "$DESKTOP_REF" "$APP_DIR/ghostty-blood.desktop"
sed -i "s|^Exec=ghostty |Exec=$BIN_DIR/ghostty |" "$APP_DIR/ghostty-blood.desktop"
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APP_DIR" >/dev/null 2>&1 || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q -t "$ICON_DIR" >/dev/null 2>&1 || true

echo "Installed Ghostty Blood:"
echo "  binary:   $BIN_DIR/ghostty"
echo "  desktop:  $APP_DIR/ghostty-blood.desktop"
echo "  config:   ~/.config/ghostty/config.toml"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "note: $BIN_DIR is not on your PATH — add: export PATH=\"$BIN_DIR:\$PATH\"" ;;
esac
