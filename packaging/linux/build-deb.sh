#!/usr/bin/env bash
# Build a Debian .deb package for Antyam from dist/antyam-linux.
# Usage: packaging/linux/build-deb.sh [binary] [output-dir]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
BIN="${1:-$ROOT/dist/antyam-linux}"
OUT_DIR="${2:-$ROOT/dist}"
VERSION="0.1.0"
ARCH="$(dpkg --print-architecture)"
if [ "$ARCH" = "arm64" ] && uname -m | grep -q aarch64; then :; fi

if [ ! -x "$BIN" ]; then
  echo "error: binary not found: $BIN" >&2
  exit 1
fi

PKG="$OUT_DIR/deb-root"
rm -rf "$PKG"
mkdir -p "$PKG/DEBIAN" "$PKG/usr/bin" "$PKG/usr/share/applications" \
         "$PKG/usr/share/icons/hicolor/256x256/apps" "$PKG/usr/share/icons/hicolor/512x512/apps" \
         "$PKG/usr/share/doc/antyam" "$PKG/usr/share/bash-completion/completions"

install -m755 "$BIN" "$PKG/usr/bin/antyam"
install -m644 "$ROOT/assets/icon-256.png" "$PKG/usr/share/icons/hicolor/256x256/apps/antyam.png"
install -m644 "$ROOT/assets/icon-512.png" "$PKG/usr/share/icons/hicolor/512x512/apps/antyam.png"
install -m644 "$ROOT/packaging/linux/antyam.desktop" "$PKG/usr/share/applications/antyam.desktop"
install -m644 "$ROOT/README.md" "$PKG/usr/share/doc/antyam/README.md"
install -m644 "$ROOT/LICENSE" "$PKG/usr/share/doc/antyam/copyright"
install -m644 "$ROOT/NOTICE.md" "$PKG/usr/share/doc/antyam/NOTICE.md"
cat > "$PKG/usr/share/bash-completion/completions/antyam" <<'EOF'
_antyam() {
    local cur="${COMP_WORDS[COMP_CWORD]}"
    if [[ "$cur" == +* || "$COMP_CWORD" -eq 1 && -z "$cur" ]]; then
        COMPREPLY=( $(compgen -W "+list-themes +list-keybinds +list-actions +list-colors +show-config +version --help --version --demo --cmd --dir --config --light --dark --check-update" -- "$cur") )
        return 0
    fi
}
complete -F _antyam antyam
EOF

cat > "$PKG/DEBIAN/control" <<EOF
Package: antyam
Version: $VERSION
Section: x11
Priority: optional
Architecture: $ARCH
Maintainer: Antyam contributors <antyam@users.noreply.github.com>
Installed-Size: $(du -sk "$PKG" | cut -f1)
Depends: libc6, libgcc-s1
Recommends: xdg-utils
Description: A fast, premium terminal emulator written in Blood
 Antyam is a Ghostty-compatible terminal emulator with tabs, split panes,
 a Quick Terminal drop-down, a command palette, Terminal Inspector, 1,340
 bundled themes, Ghostty config import and automatic updates.
Homepage: https://github.com/Nikhiluuuuuuuuu/antyam
EOF

cat > "$PKG/DEBIAN/postinst" <<'EOF'
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database -q /usr/share/applications || true
fi
if command -v gtk-update-icon-cache >/dev/null 2>&1; then
  gtk-update-icon-cache -q -t /usr/share/icons/hicolor || true
fi
if command -v update-alternatives >/dev/null 2>&1; then
  update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator /usr/bin/antyam 50 || true
fi
if command -v xdg-mime >/dev/null 2>&1; then
  xdg-mime default antyam.desktop application/x-terminal-emulator || true
fi
exit 0
EOF

cat > "$PKG/DEBIAN/prerm" <<'EOF'
#!/bin/sh
set -e
if command -v update-alternatives >/dev/null 2>&1; then
  update-alternatives --remove x-terminal-emulator /usr/bin/antyam >/dev/null 2>&1 || true
fi
exit 0
EOF

cat > "$PKG/DEBIAN/postrm" <<'EOF'
#!/bin/sh
set -e
if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database -q /usr/share/applications || true
fi
exit 0
EOF
chmod 755 "$PKG/DEBIAN/postinst" "$PKG/DEBIAN/prerm" "$PKG/DEBIAN/postrm"

DEB="$OUT_DIR/antyam_${VERSION}_${ARCH}.deb"
dpkg-deb --build --root-owner-group "$PKG" "$DEB" >/dev/null
rm -rf "$PKG"
echo "Built $DEB"
