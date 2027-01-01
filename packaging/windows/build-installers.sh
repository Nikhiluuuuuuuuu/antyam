#!/usr/bin/env bash
# Build Windows installers (NSIS setup.exe + MSI) from dist/antyam-windows-x64.exe on any host
# with `makensis` (nsis) and `wixl` (msitools).
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"
if [ ! -f dist/antyam-windows-x64.exe ] && [ -f dist/Antyam-windows-update.exe ]; then
  cp dist/Antyam-windows-update.exe dist/antyam-windows-x64.exe
fi
if [ ! -f dist/antyam-windows-x64.exe ]; then
  echo "error: dist/antyam-windows-x64.exe not found; run scripts/build-windows.sh first" >&2
  exit 1
fi
if command -v makensis >/dev/null 2>&1; then
  (cd packaging/windows && makensis -V2 antyam.nsi) >/dev/null
  echo "Built dist/Antyam-Setup-0.1.0.exe"
else
  echo "warn: makensis not installed; skipping NSIS setup.exe" >&2
fi
if command -v wixl >/dev/null 2>&1; then
  wixl -o dist/Antyam-0.1.0.msi packaging/windows/antyam.wxs
  echo "Built dist/Antyam-0.1.0.msi"
else
  echo "warn: wixl not installed; skipping MSI" >&2
fi
ls -lh dist/Antyam-Setup-0.1.0.exe dist/Antyam-0.1.0.msi 2>/dev/null || true
