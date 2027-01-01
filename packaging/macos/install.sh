#!/usr/bin/env bash
# Ghostty Blood — macOS installer.
# Usage:
#   packaging/macos/install.sh                 # install dist/Ghostty Blood.app
#   packaging/macos/install.sh --uninstall     # remove the installed app
# Installs into /Applications when writable, otherwise ~/Applications.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
APP_NAME="Ghostty Blood.app"
SRC="$ROOT/dist/$APP_NAME"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "error: this installer is for macOS (build the app on macOS with scripts/build-macos.sh)" >&2
  exit 1
fi

if [ "${1:-}" = "--uninstall" ]; then
  for dir in "/Applications" "$HOME/Applications"; do
    if [ -d "$dir/$APP_NAME" ]; then rm -rf "$dir/$APP_NAME"; echo "Removed $dir/$APP_NAME"; fi
  done
  exit 0
fi

if [ ! -d "$SRC" ]; then
  echo "error: $SRC not found — build it first with scripts/build-macos.sh" >&2
  exit 1
fi

if [ -w "/Applications" ]; then
  DEST="/Applications"
else
  DEST="$HOME/Applications"
  mkdir -p "$DEST"
fi
rm -rf "$DEST/$APP_NAME"
cp -R "$SRC" "$DEST/$APP_NAME"
echo "Installed $DEST/$APP_NAME"
echo "Launch it from Spotlight (Ghostty Blood), or run: open \"$DEST/$APP_NAME\""
