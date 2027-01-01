# Antyam

**A fast, premium terminal for Windows, Linux and macOS — written in Blood.**

![Antyam](assets/social-preview.png)

Antyam is a Ghostty-compatible terminal emulator: tabs, split panes, a Quick Terminal drop-down,
a command palette, a live Terminal Inspector, 1,340 themes, Ghostty config import and automatic
updates — rendered on native platform windows (Win32 / Direct3D 12 / DirectWrite over ConPTY,
AppKit / Metal on macOS, Wayland/X11 + wgpu on Linux).

Built on Blood's official terminal stack — `pkg/vt` (VT500/xterm emulator), `pkg/pty` (ConPTY on
Windows, POSIX PTY elsewhere), `pkg/ui.terminal` (terminal pane, graphics, links, find) and
`pkg/ui` (native GPU window). The host is derived from Blood's MIT-licensed `apps/bterm` (see
[NOTICE.md](NOTICE.md)). Antyam is not affiliated with or endorsed by the Ghostty project; see
[What "Ghostty-compatible" means](#what-ghostty-compatible-means).

> **State (v0.1.0):** `blood check`, the **192-test suite** and headless rendering pass on Linux.
> GitHub Actions builds, tests and packages Linux x86-64, macOS arm64 and Windows x64 (including
> `.deb`, `.pkg`/`.dmg`, MSI and NSIS setup). Windows and macOS binaries are built and test-checked
> in CI but were not launched interactively on those platforms while preparing this release.

## Screenshots

| Terminal | Settings |
|---|---|
| ![Terminal](docs/screenshots/demo-terminal.png) | ![Settings](docs/screenshots/demo-settings.png) |
| **Command palette** | **Split panes** |
| ![Palette](docs/screenshots/demo-palette.png) | ![Splits](docs/screenshots/demo-splits.png) |
| **Terminal Inspector** | **About & Updates** |
| ![Inspector](docs/screenshots/demo-inspector.png) | ![About](docs/screenshots/demo-about.png) |
| **Profiles** | **Connections** |
| ![Profiles](docs/screenshots/demo-profiles.png) | ![Connections](docs/screenshots/demo-connections.png) |
| **Snippets** | **Features catalog** |
| ![Snippets](docs/screenshots/demo-snippets.png) | ![Features](docs/screenshots/demo-features.png) |
| **Vertical tab sidebar** | **Background image** |
| ![Sidebar](docs/screenshots/demo-sidebar.png) | ![Background](docs/screenshots/demo-background.png) |

## What's new in 0.1.0

- **Rebrand to Antyam** — new glass terminal-prompt icon (ICO/ICNS/1024px/social banner), new
  signature **Antyam Dark / Antyam Light** themes (deep blue-graphite with ember accent), renamed
  package, binaries, config directory (`~/.config/antyam/config.toml`) and installers.
- **UI overhaul** — slim interactive **status bar** (brand, live cwd, broadcast indicator, update
  chip, theme chip), a new **About & Updates** settings tab with hero card and build info,
  accent-ringed active tab and palette selection, palette footer key hints, and refined Settings
  chrome.
- **Automatic updates** — background GitHub release check, silent download of the platform binary
  and automatic install + relaunch (`auto_update = true` by default; disable per config or in
  About). `antyam --check-update` reports status from the CLI.
- **Broadcast input** — toggle with the palette (`toggle_broadcast_input`) or status bar to mirror
  typed keys, pasted text and IME commits to every pane in the active tab.
- **Installers & OS integration** — Windows NSIS `setup.exe` + MSI (Start Menu, PATH, Explorer
  "Open Antyam here", Add/Remove Programs), Linux `.deb` + tarball with `.desktop`, icons,
  `x-terminal-emulator` alternative and MIME handler, macOS `.app` / `.dmg` / `.pkg`.
- **Lighter & faster** — release binaries built with `--opt s --lto thin` (Linux binary ~4.5 MiB,
  down from 5.5 MiB); update checks run in a detached worker so startup never waits on the network.
- **Launch profiles & default profile** — Default shell, PowerShell 7, Windows PowerShell, Command
  Prompt, Git Bash, WSL, Bash, Zsh, Fish, POSIX sh, tmux plus `[profiles]`; pick the default in
  **Settings → Profiles** and open any profile from the palette.
- **SSH host discovery & connections** — reads `~/.ssh/config` Host aliases, merges `[connections]`,
  lists them in **Settings → Connections** and palette `Connect: <name>`, and launches `ssh` in a
  new tab.
- **Snippets / workflows** — built-in platform commands plus `[snippets]`, listed in **Settings →
  Snippets** and palette `Snippet: <name>`; runs in a new tab at the current directory.
- **Read-only mode & Focus mode** — block input while watching output (status chip + palette), and
  hide all chrome for distraction-free work (`F12` / `Cmd+Shift+F`).
- **Scrollback keyboard navigation** — scroll line, page, top and bottom with
  `Shift+PageUp/PageDown`, `Cmd/Ctrl+Shift+Home/End`, or palette actions.
- **Tab recovery** — Duplicate Tab, Reopen Closed Tab (last 12), Close Other Tabs (idle tabs
  closed, running tabs kept with a notice).
- **Accent color presets** — nine live chrome accents in **Settings → Appearance**, persisted as
  `accent_color`.
- **Unified command bar** — always-visible top bar with solid ember brand tile, `ANTYAM / title`
  lockup, flat tabs with accent rule and a compact action cluster. **Settings → Features** lists
  every capability with Included / Partial / Roadmap status.
- **Dynamic command palette** — open tabs, profiles, connections, layouts, paste history and
  snippets appear ahead of the 1,340-theme catalog.
- **Background images** — PNG/JPEG/WebP/GIF/BMP/PPM/QOI/TGA behind the terminal grid, with native
  file picker, opacity slider and cover/contain/stretch fit in **Settings → Appearance**
  (`background_image`, `background_image_opacity`, `background_image_fit`).
- **Vertical tab sidebar** — collapsible full-height sidebar listing tabs with cwd captions,
  per-tab close buttons and a new-tab control (command bar sidebar button / `toggle_sidebar`).
- **Paste history** — copied text is remembered (last 20) and offered in the palette as
  `Paste: …`.
- **Launch layouts** — named multi-tab layouts under `[layouts]` (`name = "cmd1 ;; cmd2"`)
  launched from the palette as `Launch layout: <name>`.
- **Atelier design system** — warm obsidian surfaces, parchment ink and an ember accent; a
  compact 40 pt command bar; flat editorial settings without cards; a custom 24-grid stroke icon
  set drawn with canvas vectors on every host (no fallback glyphs); and unified warm Antyam
  Dark/Light terminal palettes.
- **Tab drag reordering** — drag tabs to reorder and release to drop; click selection and
  Move Tab Left/Right still work.
- **Saved sessions & layout restore** — restores the primary window's tabs, split tree and every
  pane's working directory on launch (`restore_session`, on by default; toggle in Settings →
  Behavior). Fresh shells start in place.

## Install

| Platform | Recommended | Also provided |
|---|---|---|
| Windows 10/11 x64 | `Antyam-Setup-0.1.0.exe` (NSIS wizard) | `Antyam-0.1.0.msi`, `Antyam-windows-x64.zip` (`install.ps1`) |
| Linux x64 / arm64 | `antyam_0.1.0_amd64.deb` (`sudo apt install ./antyam_0.1.0_amd64.deb`) | `Antyam-linux-x86_64.tar.gz` / `Antyam-linux-aarch64.tar.gz` (run `./install.sh`) |
| macOS arm64 | `Antyam-0.1.0.dmg` (drag to Applications) | `Antyam-0.1.0.pkg`, `Antyam-macOS.zip` |

**Windows (per-user, no admin):** run `Antyam-Setup-0.1.0.exe`. It installs to
`%LOCALAPPDATA%\Programs\Antyam`, creates Start Menu/optional Desktop shortcuts, adds `antyam` to
your user PATH, registers "Open Antyam here" in Explorer, and adds an entry in Settings → Apps.
Uninstall from there (your config in `%APPDATA%\antyam` is kept). The zip/`install.ps1` route does
the same from PowerShell. The exe is unsigned, so SmartScreen may ask for **More info → Run
anyway**.

**Linux:** `sudo apt install ./antyam_0.1.0_*.deb` (or `tar -xzf` + `./install.sh` for a per-user
`~/.local` install). Installs `antyam`, desktop entry, icons and bash completion; the `.deb`
registers Antyam as an `x-terminal-emulator` alternative and MIME handler.

**macOS:** open the `.dmg`, drag Antyam to Applications. Or `sudo installer -pkg
Antyam-0.1.0.pkg -target /`. The app is ad-hoc signed (not notarized); right-click → Open the
first time if Gatekeeper asks.

**Build from source:** `make build`, `make verify`, `make package-linux`, `make package-windows`,
`make package-macos` (see [Build](#build)). Releases are produced by
[.github/workflows/build.yml](.github/workflows/build.yml) on Linux, macOS and Windows runners.

## Features

**Interface**

- Slim **status bar**: Antyam mark, active directory, broadcast chip, update/version chip (one
  click to check/download/restart), and the current theme chip (opens the theme-filtered palette).
- Native tab strip with accent-ringed active tab, unread dots, per-pane progress (OSC 9;4), and
  overflow badge; resizable binary-tree split panes with focus ticks.
- **Quick Terminal** drop-down (`quick_terminal_hotkey`) with Ghostty placement (`top` default,
  `bottom`, `left`, `right`, `center`) and size controls.
- **Command palette** (grouped commands + all 1,340 themes, footer key hints, counts), tabbed
  **Settings** (Appearance, Text, Terminal, Behavior, Shortcuts, About) with live apply, and a
  right-docked **Terminal Inspector** drawer.
- **1,340 themes** (42 curated including Antyam Dark/Light + 1,298 Ghostty themes) with dark/light
  filter, searchable full catalog, shuffle, and cycling actions (`next_theme`, `previous_theme`,
  `random_theme`) with toasts.
- Fonts and typography controls: family, size, line height, cell width, OpenType feature strings
  (`-calt`, `ss01`, …), padding, background opacity, translucent window mode, inactive-pane
  opacity, cursor blink.
- **Broadcast input** across panes in the active tab; **Copy Scrollback**; find with match count;
  save selection as HTML; safe-paste confirmation; clipboard-write policy (`allow`/`deny`/`ask`).

**Terminal capabilities**

- 256-color + truecolor, alternative screen, scroll regions, DEC modes, mouse reporting (SGR +
  legacy), bracketed paste, focus events, Kitty keyboard protocol, Kitty graphics protocol
  (images, animations, placeholders, z-order), custom PUA glyphs, OSC 0/2 titles, OSC 7 / 9;9 cwd,
  OSC 8 hyperlinks, OSC 9/777/99 notifications, OSC 9;4 progress, OSC 22 pointer shapes,
  OSC 52 clipboard, DEC 2026 synchronized output, soft-wrap reflow, IME preedit/commit, secure
  password-prompt input, and accessibility/UIA tree.
- Shell integration hooks for Bash, Zsh and Fish (prompt marks, cwd reporting, exit status,
  `jump_to_prompt`); environment sets `TERM=xterm-256color`, `COLORTERM=truecolor`,
  `TERM_PROGRAM=GhosttyBlood` for compatibility with terminal-aware tools.
- Shells: PowerShell/pwsh, Command Prompt, Git Bash/MSYS2, WSL, Bash, Zsh, Fish, POSIX sh.

**Application & platform**

- **Updates**: background check against GitHub Releases; downloads the platform binary to the
  per-user state directory and swaps it in after exit, then relaunches. Status JSON is shared
  between the worker and GUI; `auto_update` config key toggles it.
- **Session/window**: multi-window, tabs, splits, zoom, equalize, tab reordering, close
  confirmations, fullscreen (`F11` / `Cmd+Ctrl+F`), quick terminal, remote WebSocket sessions
  (`--ws`), headless 2× PNG screenshots.
- **OS integration**: Windows Start Menu, PATH, Explorer folder context menu, App Paths, Add/Remove
  Programs; Linux `.desktop` entry, icons, MIME handler, `x-terminal-emulator` alternative; macOS
  `.app` bundle in `/Applications` with developer-tools category metadata.
- **Ghostty compatibility**: config import (theme, font-family/size/features, background-opacity,
  window-padding, scrollback-limit, shell-integration, confirm-close-surface, copy-on-select,
  cursor-style-blink, macos-option-as-alt, quick-terminal-position/size, keybinds, …), Ghostty
  discovery paths (`~/.config/ghostty/config`, `%APPDATA%\ghostty\config`, macOS Application
  Support), Ghostty-style `+` CLI (`+list-themes`, `+list-keybinds`, `+list-actions`,
  `+list-colors`, `+show-config`, `+version`) and keybind action names.

See [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md) for the full comparison against Ghostty,
Windows Terminal, kitty, Alacritty, WezTerm and iTerm2, and [docs/RESEARCH.md](docs/RESEARCH.md)
for the 2026 competitor research that drove this release. Features still on the roadmap:
tab drag/tear-out, saved sessions/profiles, background images, full Sixel rendering, tmux control
mode, vi copy mode, built-in SSH/serial, and AI command blocks.

## Build

Requirements: **Blood 0.0.30**, Clang 19+ (21 tested), platform libraries below. Release builds
use `--opt s --lto thin` for small, fast binaries.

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
blood check && blood test                      # 192 tests
blood build --release --opt s --lto thin antyam.main -o dist/antyam-linux
make package-linux                             # tar.gz + .deb
```

### Windows

Native: install Blood 0.0.30, Visual Studio Build Tools (C++ workload + Windows SDK) and
LLVM/Clang, then:

```powershell
blood build --release --opt s --lto thin antyam.main -o dist\antyam-windows-x64.exe
```

Cross-compile from Linux: `scripts/setup-windows-cross.sh && scripts/build-windows.sh`, then
`packaging/windows/build-installers.sh` (requires `nsis` + `msitools`) builds
`Antyam-Setup-0.1.0.exe` and `Antyam-0.1.0.msi`.

### macOS

```sh
scripts/build-macos.sh      # Antyam.app, zip, .pkg, .dmg, raw arm64 binary
```

## Run and configure

```sh
antyam                          # one live shell, no wizard
antyam --cmd "ssh host"         # run a command instead of the login shell
antyam --dir ~/code --dark      # start directory, force theme polarity
antyam --config path/config.toml
antyam --check-update           # check GitHub Releases and print the result
antyam --demo --headless-mode about --screenshot out.png
antyam +list-themes --plain | wc -l      # 1340
antyam +show-config --default
```

Native config: `~/.config/antyam/config.toml` (Windows `%APPDATA%\antyam\config.toml`), or
`--config <path>`. Keys mirror the importer names in snake_case plus `quick_terminal_position`,
`quick_terminal_size`, `auto_update`, `accent_color`, `default_profile`; named libraries live under
`[profiles]`, `[connections]` and `[snippets]`.

```toml
theme = "light:Antyam Light,dark:Antyam Dark"
font_family = "JetBrains Mono"
font_size = 14.0
background_opacity = 0.95
quick_terminal_hotkey = "super+grave"
quick_terminal_position = "top"
quick_terminal_size = 0.5
shell_integration = true
confirm_close = true
auto_update = true
accent_color = "#FF6B5E"
default_profile = "PowerShell 7"

[profiles]
work = "zsh -l"

[connections]
prod = "ops@prod.example"

[snippets]
deploy = "./deploy.sh"

[layouts]
dev = "git status ;; htop"
```

Ghostty config: put it at the usual Ghostty path and use **Settings → Import from Ghostty**; the
current config is backed up to `<config>.bak` first.

## Verification

```sh
scripts/verify.sh          # check + 192 tests + CLI conformance + release build + screenshots
scripts/conformance.sh     # replay the VT conformance corpus
```

- **192/192 tests pass** — config/TOML round-trips, Ghostty import, session persistence, theme catalog (all 1,340
  themes resolve; Antyam Dark/Light signature palettes pinned), keymap/action parsing, layout/tab/
  split state machine, chrome rendering contracts, status bar, About/Updates tab, inspector,
  notifications, CLI formatters, updater semver/JSON/status helpers, broadcast mirror, launch
  profiles, SSH config discovery, connections, snippets, accent color parsing, capability catalog,
  conformance.
- CLI smoke checks: `+version` (Antyam 0.1.0), `+list-themes` (1340), `+list-actions` (includes
  `toggle_broadcast_input`, `check_for_updates`, `copy_scrollback`, `toggle_inspector`,
  `toggle_fullscreen`, theme actions), `+list-keybinds`, `+list-colors`, `+show-config --default`.
- Headless render: `--demo --headless-mode terminal|settings|about|palette|splits|inspector|
  profiles|connections|snippets|features|sidebar --screenshot`, plus a real PTY run, under wgpu's software
  Vulkan adapter.
- Windows PE verified structurally (x86-64, GUI subsystem, D3D12/DXGI/DWrite/DComp/DWM/IMM32/
  GDI32/SHELL32/ole32/OLEAUT32/USER32/KERNEL32 imports, embedded icon + VERSIONINFO `0.1.0`).
- GitHub Actions builds, tests and packages Linux x86-64, macOS arm64 and Windows x64; installers
  are built in CI (`setup.exe` + MSI with NSIS/wixl, `.pkg`/`.dmg` on macOS, `.deb`/tar on Linux).

## Research & credits

- Deep research summary and sources: [docs/RESEARCH.md](docs/RESEARCH.md).
- Complete competitor feature inventory (all features + status): [docs/FEATURES.md](docs/FEATURES.md).
- Feature matrix and gaps: [docs/COMPATIBILITY.md](docs/COMPATIBILITY.md).
- All 24 Hermes bot profiles consulted on the original build are archived under
  [bot-replies/](bot-replies) and summarized in [docs/BOT_REVIEW.md](docs/BOT_REVIEW.md).
- This project: MIT (see [LICENSE](LICENSE)). Blood compiler/std/packages and `apps/bterm`:
  MIT, Copyright (c) 2026 Anomaly. Ghostty themes: from Ghostty's published theme release,
  originally iTerm2-Color-Schemes (MIT, Copyright (c) 2011 to Present Mark Badolato). See
  [NOTICE.md](NOTICE.md). Antyam uses "Ghostty" only to describe config/theme compatibility and is
  not affiliated with or endorsed by it.
