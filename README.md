# Ghostty Blood

**A Ghostty-compatible terminal for Windows, Linux and macOS — written in Blood.**

![Ghostty Blood](assets/social-preview.png)

Tabs, split panes, a Quick Terminal drop-down, your existing Ghostty config, a Terminal Inspector
and 1,340 themes (1,298 Ghostty themes + 42 curated) on native platform windows:
Win32 / Direct3D 12 / DirectWrite over ConPTY, AppKit / Metal on macOS, and Wayland/X11 + wgpu on
Linux.

Built on Blood's official terminal stack — `pkg/vt` (VT500/xterm emulator), `pkg/pty` (ConPTY on
Windows, POSIX PTY elsewhere), `pkg/ui.terminal` (terminal pane, graphics, links, find) and
`pkg/ui` (native GPU window). The application host is derived from Blood's MIT-licensed
`apps/bterm` (see [NOTICE.md](NOTICE.md)). Ghostty Blood is not affiliated with or endorsed by the
Ghostty project; see [What "Ghostty-compatible" means](#what-ghostty-compatible-means).

> **State (v0.1.0):** `blood check`, the 173-test suite and headless rendering pass on Linux
> (aarch64, headless wgpu/lavapipe). GitHub Actions builds and tests the project on
> **Linux x86-64, macOS arm64 and Windows x64** — all three jobs are green and the release carries
> artifacts for all four targets (Linux x86-64 + aarch64, macOS arm64 `.app`, Windows x64 zip). The
> Windows PE and macOS app were built and test-checked in CI, not launched interactively in this
> environment.

## Screenshots

| Terminal | Settings |
|---|---|
| ![Terminal demo](docs/screenshots/demo-terminal.png) | ![Settings](docs/screenshots/demo-settings.png) |
| **Command palette** | **Split panes** |
| ![Command palette](docs/screenshots/demo-palette.png) | ![Split panes](docs/screenshots/demo-splits.png) |
| **Terminal Inspector** | **Real PTY session** |
| ![Inspector](docs/screenshots/demo-inspector.png) | ![PTY check](docs/screenshots/pty-check.png) |

## Highlights

- **Terminal Inspector** — right-docked live drawer (palette → *Toggle Terminal Inspector*,
  `Ctrl+Shift+I` / `Cmd+Shift+I`) showing session title/cwd/shell/theme, viewport and scrollback
  stats, cursor cell codepoint/attributes/colors, mouse + keyboard protocol flags, Kitty graphics
  counts and the live 16-color palette.
- **Theme studio** — Appearance has **All 1340** (opens the command palette pre-filtered to the
  full catalog) and **Shuffle** (random theme). New actions `next_theme`, `previous_theme`,
  `random_theme`, each with a toast naming the new theme.
- **Fullscreen** (`toggle_fullscreen`, `F11` / `Cmd+Ctrl+F`), `inspector:toggle` alias and new
  palette commands.
- **Copy Scrollback** — `copy_scrollback` action / palette command copies the full buffer as text.
- **New brand** — redesigned glossy blood-drop cursor icon (ICO + ICNS + 1024 px), refreshed window
  chrome (accented active-tab underline, accent-ringed palette selection, branded Settings footer).

## Install

### Windows 10/11 (x64, no admin)

Use the release zip (built by `scripts/build-windows.sh`) — it contains `ghostty.exe`, `install.ps1`,
`uninstall.ps1` and the docs. If Windows reports a missing `VCRUNTIME140.dll`, install the x64
**Microsoft Visual C++ Redistributable** first.

```powershell
Expand-Archive .\Ghostty-Blood-windows-x64.zip -DestinationPath .
cd .\ghostty-blood
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

That copies the app to `%LOCALAPPDATA%\Programs\GhosttyBlood`, adds a **Ghostty Blood** Start Menu
shortcut and adds the folder to your user `PATH`. Add `-DesktopShortcut` for a desktop icon; run
`uninstall.ps1` to remove it (config is kept). The exe is unsigned, so SmartScreen may warn —
choose **More info → Run anyway**.

### Linux (x64 / arm64)

```sh
# from the release tarball
tar -xzf Ghostty-Blood-linux-$(uname -m).tar.gz
cd Ghostty-Blood-linux-$(uname -m) && ./install.sh

# or from a source checkout (builds release binary, then installs per-user)
make install          # installs ~/.local/bin/ghostty + desktop entry + icons
make install-uninstall
```

The installer also works with `PREFIX=/usr/local` for a system-wide install.

### macOS (Apple Silicon)

On a Mac with Xcode command line tools and Blood 0.0.30 on `PATH`:

```sh
scripts/build-macos.sh            # builds dist/Ghostty Blood.app + dist/Ghostty-Blood-macOS.zip
packaging/macos/install.sh        # copies to /Applications or ~/Applications
```

### Cross-platform CI

[.github/workflows/build.yml](.github/workflows/build.yml) builds release artifacts on
`ubuntu-latest`, `macos-latest` and `windows-latest` (manual `workflow_dispatch` or `v*` tags).

## Platform, shell and terminal support

| Platform | Backend | Status |
|---|---|---|
| Windows 10/11 x64 | Win32 + DirectComposition + D3D12 + DirectWrite + IMM32 + UIA, ConPTY | PE verified; native CI build + tests pass; not launched on hardware here |
| Linux x64/arm64 | Wayland/X11 + wgpu (Vulkan), POSIX PTY | Built + tested here (aarch64) and in CI (x86-64) |
| macOS arm64 | AppKit + Metal, POSIX PTY | Built, tested and bundled by CI on `macos-latest`; not launched here |

- **Shells:** PowerShell, PowerShell 7, Command Prompt, Git Bash/MSYS2, WSL, Bash, Zsh, Fish, POSIX sh.
- **Environment:** `TERM=xterm-256color`, `COLORTERM=truecolor`, `TERM_PROGRAM=GhosttyBlood`.
- **Terminal programs:** 256-color + truecolor, alternate screen, mouse reporting (SGR + legacy),
  bracketed paste, focus events, Kitty keyboard + graphics protocols, OSC 7/9/52/133, IME.
- Full feature comparison against Ghostty, Windows Terminal, kitty, Alacritty, WezTerm and iTerm2 —
  including what is **not** implemented yet — is in [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md).

## Features

**Terminal**

- Multi-window, multi-tab, resizable binary-tree split panes, tab reordering, MRU tab switching.
- **Quick Terminal**: a floating drop-down toggled from a global hotkey (`quick_terminal_hotkey`),
  hides on focus loss, positioned with Ghostty's `quick-terminal-position` (`top` default, `bottom`,
  `left`, `right`, `center`) and `quick-terminal-size` (`%` of the screen along the placement axis).
- **1,340 themes**: 42 curated (Blood Dark/Light + bterm catalog) plus 1,298 Ghostty themes from the
  Ghostty themes release `2026-12-21`. `theme = "light:Catppuccin Latte,dark:Catppuccin Mocha"`
  works; any bundled theme is selectable by name in `config.toml`, `+list-themes`, or the palette.
- Fonts: monospace family, `font_size`, `line_height`, `cell_width`, `font_features`
  (CSS-style features passed to the host font engine, e.g. `-calt`, `ss01`).
- Background opacity, translucent window (`glass`), inactive-pane opacity, padding.
- Find (`Ctrl+Shift+F`), copy/paste with clipboard-write policy (`allow`, `deny`, `ask`), copy on
  select, safe-paste confirmation, OSC 52 clipboard, selection to sanitized HTML.
- OSC 8 hyperlinks (hover/click, local-file reveal), OSC 0/2 titles, OSC 7 / 9;9 working directory,
  OSC 133 prompt marks and prompt jumping, shell integration hooks (Zsh/Bash/Fish).
- Notifications (OSC 9, OSC 777, OSC 99), progress bars (OSC 9;4), pointer shapes (OSC 22),
  DEC 2026 synchronized output, DEC line sizes and soft-wrap reflow on resize.
- Kitty graphics protocol (inline images, animations, Unicode placeholders, z-order) and custom PUA
  glyphs, decoded into GPU textures by `ui.terminal`.
- IME preedit/commit, password-prompt handling, accessibility descriptions for the terminal root,
  find bar and dialogs.
- Remote sessions over WebSocket (`--ws`), optional auth header (`--auth-env`), headless 2x PNG
  capture (`--screenshot`).
- Command palette (commands + every theme), tabbed Settings modal with live apply, close
  confirmations, fullscreen toggle, **Terminal Inspector**, **Copy Scrollback**.

**Ghostty compatibility**

- **Ghostty config import** (Settings → Import from Ghostty, confirmation required; existing
  config backed up as `*.bak`). Imported keys: `theme`, `font-family`, `font-size`, `font-feature`,
  `background-opacity`, `unfocused-split-opacity`, `window-padding-x`, `window-padding-y`,
  `scrollback-limit`, `shell-integration`, `confirm-close-surface`, `copy-on-select`,
  `cursor-style-blink`, `macos-option-as-alt`, `quick-terminal-position`, `quick-terminal-size`,
  and `keybind` (including `clear`, `unbind`, `text:` payloads, `=` chords). Unknown options are
  reported as warnings.
- **Ghostty discovery paths**: macOS `~/Library/Application Support/com.mitchellh.ghostty/config`;
  Linux `$XDG_CONFIG_HOME/ghostty/config` then `~/.config/ghostty/config`; Windows
  `%APPDATA%\ghostty\config` then `%LOCALAPPDATA%\ghostty\config`.
- **Ghostty-style `+` CLI**: `+list-themes [--plain] [--dark|--light|--color=dark|light|all]`,
  `+list-keybinds`, `+list-actions`, `+list-colors [--plain] [theme]`, `+show-config [--default]`,
  `+version`.
- **Ghostty-style keybind actions** (`new_tab`, `close_surface`, `new_split:right`, `goto_split:left`,
  `resize_split:...`, `toggle_quick_terminal`, `toggle_command_palette`, `start_search`,
  `copy_to_clipboard`, `jump_to_prompt:-1`, `toggle_fullscreen`, `toggle_inspector` /
  `inspector:toggle`, `text:...`, …) plus `next_theme`, `previous_theme`, `random_theme`,
  `copy_scrollback` — see `ghostty +list-actions`.
- Native TOML config at `$XDG_CONFIG_HOME/ghostty/config.toml` (Windows
  `%APPDATA%\ghostty\config.toml`) with live hot-reload; separate from Ghostty's own config.

## What "Ghostty-compatible" means

It means config and theme compatibility plus the terminal features listed above. It does **not**
mean a port of Ghostty's Zig source, nor complete feature parity with every terminal:

- The emulator is Blood's `pkg/vt` (VT500/xterm, Kitty graphics/keyboard, OSC 133, Sixel parsing,
  DEC 2026, reflow), not `libghostty-vt`. VT conformance is checked by our own corpus
  (`conformance_tests.blood`) and the 173-test suite, not diffed against Ghostty's test suite.
- Ghostty config's inline `background` / `foreground` / `palette` overrides, `window-decoration`,
  `background-blur`, `gtk-single-instance` and similar platform options are not imported (they warn
  as ignored).
- Not yet implemented (see [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md)): tab drag reordering,
  sessions/saved profiles, broadcast input to panes, background images, full Sixel rendering,
  built-in SSH/serial.
- `wss://` remote sessions use Blood's unaudited TLS backend (`tls.Unaudited`) — not for production.

## Build

Requirements: **Blood 0.0.30**, Clang 19+ (21 tested), and the platform libraries below.

### Linux (host build)

```sh
sudo apt-get install -y clang lld libwayland-dev libxkbcommon-dev libxkbcommon-x11-dev \
  libxcb1-dev libxcb-randr0-dev libharfbuzz-dev libfontconfig-dev libfreetype-dev libdbus-1-dev \
  libvulkan-dev pkg-config
# wgpu-native v29.0.1.1 (use the x86_64 zip on x86-64):
mkdir -p ~/.local/wgpu-native && cd ~/.local/wgpu-native
curl -fsSL -o wgpu.zip https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-aarch64-release.zip
unzip -q -o wgpu.zip && mkdir -p bin
cat > bin/wgpu-clang <<'EOF'
#!/bin/sh
prefix="$HOME/.local/wgpu-native"
exec clang -DUI_LINUX_HAS_WGPU=1 -I"$prefix/include" -L"$prefix/lib" -Wl,-rpath,"$prefix/lib" "$@"
EOF
chmod +x bin/wgpu-clang

export BLOOD_CC="$HOME/.local/wgpu-native/bin/wgpu-clang"
blood check
blood test                      # 173 tests
blood build --release ghostty.main -o dist/ghostty-linux
make package-linux              # dist/Ghostty-Blood-linux-<arch>.tar.gz
```

### Windows (native build)

Install Blood 0.0.30 from its official installer, Visual Studio Build Tools (C++ desktop workload +
Windows SDK) and LLVM/Clang, then:

```powershell
blood test
blood build --release ghostty.main -o dist\ghostty.exe
.\dist\ghostty.exe
```

### Cross-compile the Windows exe from Linux

Blood's Windows target is `x86_64-pc-windows-msvc`; on Linux, `clang` + `lld-link` need a Windows
SDK/CRT from `xwin`, bind-mounted at `/usr/local/include/xwin` (see
[scripts/setup-windows-cross.sh](scripts/setup-windows-cross.sh)).

```sh
scripts/setup-windows-cross.sh
scripts/build-windows.sh        # dist/ghostty-windows-x64.exe
```

### macOS

```sh
scripts/build-macos.sh          # dist/Ghostty Blood.app, dist/Ghostty-Blood-macOS.zip
packaging/macos/install.sh
```

## Run and configure

```sh
ghostty                          # one live shell, no wizard
ghostty --cmd "ssh host"         # run a command instead of the login shell
ghostty --dir ~/code --dark      # start directory, force a theme polarity
ghostty --config path/config.toml
ghostty --demo                   # renderer showcase
ghostty --demo --headless-mode settings --screenshot out.png
ghostty +list-themes --plain | wc -l      # 1340
ghostty +list-colors "Kanagawabones"
ghostty +show-config --default
```

- Native config (TOML): `~/.config/ghostty/config.toml` (Windows `%APPDATA%\ghostty\config.toml`),
  or `--config <path>`. Keys mirror the importer names in snake_case plus `quick_terminal_position`
  and `quick_terminal_size`.
- Ghostty config: put it at the usual Ghostty path and use **Settings → Import from Ghostty**; the
  current config is backed up to `<config>.bak` first.

Example `config.toml`:

```toml
theme = "light:Catppuccin Latte,dark:Catppuccin Mocha"
font_family = "JetBrains Mono"
font_size = 14.0
background_opacity = 0.95
quick_terminal_hotkey = "super+grave"
quick_terminal_position = "top"
quick_terminal_size = 0.5
shell_integration = true
confirm_close = true
```

## Verification

```sh
scripts/verify.sh          # check + 173 tests + CLI conformance + screenshots
scripts/conformance.sh     # replay the VT conformance corpus (5 tests)
```

- `blood check` and `blood test`: **173/173 pass** — config/TOML round-trips, Ghostty import, theme
  catalog (every theme resolves; polarity matches luminance), keymap/chord parsing, layout/tab/split
  state machine, chrome rendering contracts, inspector, notifications, CLI formatters, conformance.
- `conformance_tests.blood`: SGR truecolor/256/attributes/underline; OSC 0/7/8/133; alternate
  screen, DECSC/DECRC, DEC 2026, reflow resize; wide/combining graphemes and search; DA/CPR/OSC 52.
- CLI smoke checks: `+version` (0.1.0), `+list-themes` (1340 names), `+list-actions`,
  `+list-keybinds`, `+list-colors`, `+show-config --default`.
- Headless render: `--demo --headless-mode terminal|settings|palette|splits|inspector --screenshot`
  plus a real PTY run under wgpu's software Vulkan adapter.
- Windows artifact: `llvm-objdump -f` → `coff-x86-64`; `-p` → `Subsystem 00000002 (Windows GUI)`,
  D3D12/DXGI/DWrite/DComp/DWM/IMM32/GDI32/SHELL32/ole32/OLEAUT32/USER32/KERNEL32 imports; embedded
  `ICON`, `GROUP_ICON` and VERSIONINFO. Wine on this arm64 host cannot load x86-64 PE binaries.
- GitHub Actions `Build` workflow (run 53150226444): **linux**, **macos** and **windows** jobs all
  succeeded — `blood check`, `blood test`, release build and artifact packaging on each OS.

## Bot review

All 24 Hermes bot profiles on the build box were consulted; replies are kept verbatim in
[bot-replies/](bot-replies) and synthesized in [docs/BOT_REVIEW.md](docs/BOT_REVIEW.md). The
consensus "single best feature" was **Quick Terminal**, so Ghostty's placement/size options drive
the drop-down. The CTO's conformance gate became `conformance_tests.blood` and `scripts/verify.sh`;
visual-brand's drop-cursor motif became `assets/ghostty.ico`; docs-writer/editor shaped this README.

## Credits and license

- This project: MIT (see [LICENSE](LICENSE)).
- Blood compiler, `std`, `pkg/*`, and `apps/bterm` (host basis): MIT, Copyright (c) 2026 Anomaly —
  see [NOTICE.md](NOTICE.md).
- Ghostty themes (1,298 files) come from Ghostty's published theme release, originally from
  iTerm2-Color-Schemes (MIT, Copyright (c) 2011 to Present Mark Badolato). GHOSTTY is the name of
  the Ghostty project; this project uses "Ghostty" only to describe config/theme compatibility and
  is not affiliated with or endorsed by it.
