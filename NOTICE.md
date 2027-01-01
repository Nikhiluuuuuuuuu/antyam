# NOTICE

Antyam is derived from and depends on MIT-licensed software. Their notices are reproduced
below and must accompany source and binary distributions.

## Blood — compiler, standard library, packages, and `apps/bterm`

Source: https://github.com/anomalyco/blood (tag `v0.0.30`, commit `c28f09053cb2fdabfd3bd6ee6aa8222ad3614309`)

The application host in this repository is adapted from `apps/bterm` at that tag. Dependencies
used from the Blood package catalog (`pkg/`): `ui`, `ui.app`/`ui.desktop`, `ui.tokens`,
`ui.terminal`, `vt`, `pty`, `http`, `tls`, `log`, `toml`, `motion`, `color`, `image`, `gpu`, `abi`,
`html`, `schedule`, and `std`.

```
MIT License

Copyright (c) 2026 Anomaly

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Ghostty themes and iTerm2-Color-Schemes

The 1,298 Ghostty theme entries appended to `themes.blood` are generated from the Ghostty themes
release `ghostty-themes-release-20261221-150527-81b7607`
(https://deps.files.ghostty.org/ghostty-themes-release-20261221-150527-81b7607.tgz), the theme
bundle Ghostty itself ships. Those theme files originate from the iTerm2-Color-Schemes project.

Source: https://github.com/mbadolato/iTerm2-Color-Schemes

```
MIT License

Copyright (c) 2011 to Present Mark Badolato

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

## Ghostty name

GHOSTTY is the name of the Ghostty project (https://ghostty.org). Antyam is an independent
project; it is not affiliated with, sponsored by, or endorsed by Ghostty or its authors. The name
"Ghostty" is used only to describe compatibility with Ghostty's configuration and theme formats.
The icon (`assets/antyam.ico`) is original artwork (a blood-drop block cursor), not Ghostty's
ghost logo. Anyone distributing this project commercially should review trademark use with
counsel.

## Changes from `apps/bterm` v0.0.30

- Renamed package/namespace to `ghostty` (binary `ghostty`, product "Antyam"), rebranded
  user-facing strings, config directory, notifications, and Windows VERSIONINFO.
- Added 1,298 Ghostty themes to the bundled catalog (1,340 total) via `scripts/gen_themes.py`;
  curated themes remain first so their tuned selection alpha/highlights are preserved.
- Wired Ghostty-style `+` CLI commands: `+list-themes`, `+list-keybinds`, `+list-actions`,
  `+list-colors`, `+show-config`, `+version` (`args.blood`, `main.blood`, `cli_cmds.blood`).
- Extended the Ghostty config importer and TOML config with `quick-terminal-position` /
  `quick_terminal_position` and `quick-terminal-size` / `quick_terminal_size`; added Windows
  Ghostty config discovery (`%APPDATA%\ghostty\config`, `%LOCALAPPDATA%\ghostty\config`).
- Quick Terminal placement now supports top/bottom/left/right/center with percentage sizing and
  defaults to Ghostty's full-width top drop-down instead of a centered panel.
- Added `conformance_tests.blood` (5 VT conformance tests), `scripts/verify.sh`,
  `scripts/conformance.sh`, `scripts/setup-windows-cross.sh`, `scripts/build-windows.sh`,
  `scripts/gen_icon.py`, `scripts/gen_themes.py`, `scripts/consult_bots.py`.
- New icon (`assets/antyam.ico`, `assets/icon-256.png`) and this documentation set.

## Rename to Antyam and 0.1.0 additions

- Terminal Inspector drawer wired to the palette and `Ctrl+Shift+I` / `Cmd+Shift+I`, with live
  snapshot capture for the active pane and pane shell recording.
- `next_theme`, `previous_theme`, `random_theme`, `toggle_inspector` (`inspector:toggle` alias),
  `toggle_fullscreen`, and `copy_scrollback` actions, palette entries, default bindings, and theme
  switch toasts.
- Appearance settings buttons: **All 1,340** (palette pre-filtered to the theme catalog) and
  **Shuffle** (random theme).
- Redesigned brand: glossy blood-drop cursor icon (PNG 256/512/1024, multi-size ICO, ICNS,
  `assets/social-preview.png`), accent-ringed active tab, accent-bordered palette selection, and a
  branded Settings sidebar footer.
- Cross-platform packaging: Linux desktop entry + `packaging/linux/install.sh` +
  `scripts/package-linux.sh`; macOS `Info.plist`, `scripts/build-macos.sh`,
  `packaging/macos/install.sh`; Windows installer scripts; root `Makefile`;
  `.github/workflows/build.yml` for Linux/macOS/Windows builds.
- Shell environment now advertises `TERM_PROGRAM=GhosttyBlood` (alongside `TERM=xterm-256color`
  and `COLORTERM=truecolor`); compatibility matrix in `docs/COMPATIBILITY.md`.
- Renamed the project to **Antyam** (package `antyam`, namespace `antyam`, binaries `antyam`,
  default title/product "Antyam", native config directory `~/.config/antyam/config.toml`,
  artifact/installer names). Ghostty compatibility terms, import paths and the `+` CLI remain.
- New brand identity: glass terminal-prompt icon (`assets/antyam.ico`, `antyam.icns`,
  `icon-*.png`, `social-preview.png`); Antyam Dark/Light signature themes with custom palettes;
  brand accent updated to ember coral.
- UI: bottom status bar (brand, cwd, broadcast, update and theme chips), About & Updates settings
  tab, accented active tab + palette selection, palette footer key hints (Esc).
- Features: broadcast input across panes (`toggle_broadcast_input`), background GitHub update
  worker with automatic install/relaunch (`--update-worker`, `--check-update`, `auto_update`),
  update status model.
- Packaging: Windows NSIS `setup.exe` + MSI + enhanced `install.ps1`/`uninstall.ps1` (PATH,
  Explorer context menu, App Paths, Add/Remove Programs); Linux `.deb` + desktop entry + MIME +
  `x-terminal-emulator` alternative; macOS `.pkg`/`.dmg` + `Info.plist` (org.antyam.app);
  GitHub Actions matrix for Linux/macOS/Windows and installers.
- Build: release binaries use `--opt s --lto thin` (~4.5 MiB Linux binary); 188 tests.
- Second UI/feature pass: editorial flat UI (solid brand tile, flat rule tabs, flat status bar,
  outlined keycaps, micro-labels, flat cards and square controls); background images via the
  pure-Blood `image` package with GPU upload, native file picker, opacity and fit; vertical tab
  sidebar; paste history; `[layouts]` launch configurations; config fields `background_image`,
  `background_image_opacity`, `background_image_fit`, `layouts`; `--headless-mode sidebar`.
- UI/feature pass: always-visible unified command bar with brand mark and accent gradients;
  accent color presets (`accent_color`); launch profiles (`[profiles]`, `default_profile`,
  Settings → Profiles); SSH host discovery + custom `[connections]` (Settings → Connections);
  starter/custom snippets (`[snippets]`, Settings → Snippets); read-only and focus modes; scrollback
  keyboard navigation; Duplicate/Reopen Closed/Close Other Tabs; dynamic command palette entries
  for tabs/profiles/connections/snippets; in-app capability catalog (Settings → Features);
  `--headless-mode profiles|connections|snippets|features`.

## Tools used at build time (not redistributed)

- `xwin` 0.10.0 (Apache-2.0/MIT) to fetch MSVC CRT and Windows SDK headers/libraries for
  cross-compilation; `wgpu-native` v29.0.1.1 (MIT/Apache-2.0) for Linux rendering.
