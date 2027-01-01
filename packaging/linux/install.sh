#!/usr/bin/env bash
# Antyam — per-user (or system) Linux installer with desktop integration.
# Usage:
#   ./install.sh                               # from inside the release tarball
#   packaging/linux/install.sh                 # from a source checkout (dist/antyam-linux)
#   packaging/linux/install.sh <binary>        # install a specific binary
#   packaging/linux/install.sh --uninstall     # remove the install
# Environment:
#   PREFIX  install prefix (default: $HOME/.local; use /usr for system-wide)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ -d "$SCRIPT_DIR/../packaging/linux" ]; then
  ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
  SRC_DEFAULT="$ROOT/dist/antyam-linux"
  ASSET_REF="$ROOT/assets"
  DESKTOP_REF="$ROOT/packaging/linux/antyam.desktop"
else
  # Release tarball layout: binary, icons and desktop file sit next to install.sh.
  ROOT="$SCRIPT_DIR"
  SRC_DEFAULT="$SCRIPT_DIR/antyam"
  ASSET_REF="$SCRIPT_DIR"
  DESKTOP_REF="$SCRIPT_DIR/antyam.desktop"
fi

PREFIX="${PREFIX:-$HOME/.local}"
BIN_DIR="$PREFIX/bin"
APP_DIR="$PREFIX/share/applications"
ICON_DIR="$PREFIX/share/icons/hicolor"
DOC_DIR="$PREFIX/share/doc/antyam"

if [ "${1:-}" = "--uninstall" ]; then
  rm -f "$BIN_DIR/antyam" "$APP_DIR/antyam.desktop" \
        "$ICON_DIR/256x256/apps/antyam.png" \
        "$ICON_DIR/512x512/apps/antyam.png"
  rm -rf "$DOC_DIR"
  if [ "$BIN_DIR" = "/usr/bin" ] && command -v update-alternatives >/dev/null 2>&1; then
    update-alternatives --remove x-terminal-emulator /usr/bin/antyam >/dev/null 2>&1 || true
  fi
  command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APP_DIR" >/dev/null 2>&1 || true
  echo "Removed Antyam from $PREFIX"
  exit 0
fi

SRC="${1:-$SRC_DEFAULT}"
if [ ! -x "$SRC" ]; then
  echo "error: binary not found or not executable: $SRC" >&2
  echo "Build it first:  BLOOD_CC=\"$HOME/.local/wgpu-native/bin/wgpu-clang\" blood build --release antyam.main -o dist/antyam-linux" >&2
  exit 1
fi

install -Dm755 "$SRC" "$BIN_DIR/antyam"
install -Dm644 "$ASSET_REF/icon-256.png" "$ICON_DIR/256x256/apps/antyam.png"
install -Dm644 "$ASSET_REF/icon-512.png" "$ICON_DIR/512x512/apps/antyam.png"
install -Dm644 "$DESKTOP_REF" "$APP_DIR/antyam.desktop"
sed -i "s|^Exec=antyam |Exec=$BIN_DIR/antyam |" "$APP_DIR/antyam.desktop"
for doc in README.md LICENSE NOTICE.md; do
  if [ -f "$ROOT/$doc" ]; then
    install -Dm644 "$ROOT/$doc" "$DOC_DIR/$doc"
  fi
done
command -v update-desktop-database >/dev/null 2>&1 && update-desktop-database "$APP_DIR" >/dev/null 2>&1 || true
command -v gtk-update-icon-cache >/dev/null 2>&1 && gtk-update-icon-cache -q -t "$ICON_DIR" >/dev/null 2>&1 || true
# OS integration: default handler for terminal-emulator files and x-terminal-emulator alternative.
if command -v xdg-mime >/dev/null 2>&1; then
  xdg-mime default antyam.desktop application/x-terminal-emulator >/dev/null 2>&1 || true
fi
if [ "$BIN_DIR" = "/usr/bin" ] && command -v update-alternatives >/dev/null 2>&1; then
  update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator /usr/bin/antyam 50 >/dev/null 2>&1 || true
fi

echo "Installed Antyam:"
echo "  binary:   $BIN_DIR/antyam"
echo "  desktop:  $APP_DIR/antyam.desktop"
echo "  config:   ~/.config/antyam/config.toml"
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;
  *) echo "note: $BIN_DIR is not on your PATH — add: export PATH=\"$BIN_DIR:\$PATH\"" ;;
esac
