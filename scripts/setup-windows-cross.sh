#!/bin/sh
# One-time setup for cross-compiling Ghostty Blood from Linux to x86_64-pc-windows-msvc.
# Installs xwin's MSVC CRT + Windows SDK under ~/.local/xwin, bind-mounts the tree at
# /usr/local/include/xwin (Blood's external-package header guard only accepts system include
# roots), and writes tools/win-clang. Needs: clang, lld-link, curl, tar, and sudo for the mount.
set -eu

ROOT=$(cd "$(dirname "$0")/.." && pwd)
XWIN_VERSION=0.10.0
DEST="$HOME/.local/xwin"
MOUNT=/usr/local/include/xwin

command -v clang >/dev/null 2>&1 || { echo "error: clang is required" >&2; exit 1; }
command -v lld-link >/dev/null 2>&1 || { echo "error: lld-link is required (install lld)" >&2; exit 1; }

case "$(uname -sm)" in
  "Linux aarch64") XWIN_TRIPLE=aarch64-unknown-linux-musl ;;
  "Linux x86_64")  XWIN_TRIPLE=x86_64-unknown-linux-musl ;;
  *) echo "error: unsupported host $(uname -sm); use native Windows or xwin on Linux" >&2; exit 1 ;;
esac

if [ ! -x "$DEST/crt/.ok" ] && [ ! -d "$DEST/crt/include" ]; then
  mkdir -p "$HOME/.local/xwin-bin"
  ARCHIVE="$HOME/.local/xwin-bin/xwin-$XWIN_VERSION-$XWIN_TRIPLE.tar.gz"
  if [ ! -x "$HOME/.local/xwin-bin/xwin-$XWIN_VERSION-$XWIN_TRIPLE/xwin" ]; then
    echo "Downloading xwin $XWIN_VERSION ($XWIN_TRIPLE)..."
    curl -fsSL -o "$ARCHIVE" "https://github.com/Jake-Shadle/xwin/releases/download/$XWIN_VERSION/xwin-$XWIN_VERSION-$XWIN_TRIPLE.tar.gz"
    tar xzf "$ARCHIVE" -C "$HOME/.local/xwin-bin"
  fi
  echo "Downloading MSVC CRT + Windows SDK and splatting to $DEST (about 630 MB)..."
  "$HOME/.local/xwin-bin/xwin-$XWIN_VERSION-$XWIN_TRIPLE/xwin" --accept-license \
    --cache-dir "$HOME/.local/xwin-cache" splat --output "$DEST"
fi

if [ ! -d "$MOUNT/crt/include" ]; then
  sudo mkdir -p "$MOUNT"
  sudo mount --bind "$DEST" "$MOUNT"
fi

mkdir -p "$ROOT/tools"
cat > "$ROOT/tools/win-clang" <<'EOF'
#!/bin/sh
# Cross clang for x86_64-pc-windows-msvc using the xwin SDK/CRT mounted at /usr/local/include/xwin.
# Adds MSVC include/lib paths only when the invocation targets Windows; otherwise passes through.
X="/usr/local/include/xwin"
WANT=0
for a in "$@"; do
  case "$a" in
    *windows*) WANT=1 ;;
  esac
done
if [ "$WANT" = "1" ]; then
  exec clang --target=x86_64-pc-windows-msvc \
    -isystem "$X/crt/include" \
    -isystem "$X/sdk/include/10.0.26100/ucrt" \
    -isystem "$X/sdk/include/10.0.26100/shared" \
    -isystem "$X/sdk/include/10.0.26100/um" \
    -L"$X/crt/lib/x86_64" \
    -L"$X/sdk/lib/ucrt/x86_64" \
    -L"$X/sdk/lib/um/x86_64" \
    "$@"
fi
exec clang "$@"
EOF
chmod +x "$ROOT/tools/win-clang"
echo "Windows cross toolchain ready: $ROOT/tools/win-clang"
