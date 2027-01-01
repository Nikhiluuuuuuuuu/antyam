# Compatibility

Antyam aims to be a drop-in daily terminal: Ghostty-compatible config and CLI,
Ghostty's bundled theme set, full VT processing, and shell integration for the common
interactive shells. This page records what is verified today and what is not.

## Operating systems

| Platform | Build path | Status |
|---|---|---|
| Windows 10/11 (x64) | `scripts/build-windows.sh` (cross-build) or native `blood build --release`; GUI subsystem, D3D12 + DirectWrite, ConPTY | PE verified; native CI build + 188 tests pass on `windows-latest`; installers built with NSIS/wixl; not launched interactively here |
| Linux (x64 / arm64) | `scripts/verify.sh`, `scripts/package-linux.sh`, `packaging/linux/build-deb.sh` | Built, tested (188 tests), screenshotted headlessly on aarch64; x86-64 build, tests and .deb pass in CI |
| macOS (Apple Silicon) | `scripts/build-macos.sh`, `packaging/macos/install.sh` | Built, tested and packaged as `.app`/`.pkg`/`.dmg` by CI on `macos-latest`; not launched here |

The GUI layer is Blood's own `pkg/ui` stack, which ships native backends for all three
platforms (Wayland/X11 + wgpu, AppKit + Metal, Win32 + D3D12).

## Shells and terminal programs

- Shells: PowerShell, PowerShell 7 (`pwsh`), Command Prompt, Git Bash / MSYS2, WSL (via
  `wsl.exe` as a command), Bash, Zsh, Fish, POSIX `sh`.
- TERM environment: `TERM=xterm-256color`, `COLORTERM=truecolor`,
  `TERM_PROGRAM=GhosttyBlood`, `TERM_PROGRAM_VERSION=0.1.0`.
- Shell integration scripts are staged for Bash, Zsh and Fish (prompt marks, cwd reporting,
  exit codes); `shell-integration` config option controls it.
- Full-screen TUIs use the `vt` package's VT parser and `ui.terminal` renderer: 256-color and
  24-bit color, alternate screen, scroll regions, DEC modes, mouse reporting (SGR + legacy),
  bracketed paste, focus events, Kitty keyboard protocol, Kitty graphics protocol, OSC 7/9/52/133,
  hyperlinks, IME text input and Windows ConPTY.

## Feature comparison

Legend: yes = implemented here; partial = subset or config-gated; no = not implemented.

| Feature | Antyam | Ghostty | Windows Terminal | kitty | Alacritty | WezTerm | iTerm2 |
|---|---|---|---|---|---|---|---|
| Tabs | yes | yes | yes | yes | no | yes | yes |
| Split panes | yes | yes | yes | yes | no | yes | yes |
| Quick Terminal / drop-down | yes | yes (macOS) | no (quake in WT?) | no | no | no | yes (hotkey window) |
| Command palette | yes | yes (macOS) | yes | yes | no | yes | no |
| 1,340 Ghostty themes | yes | yes | partial | partial | partial | partial | partial |
| Ghostty config import | yes | yes | no | no | no | no | no |
| Ghostty `+list-*` CLI | yes | yes | no | no | no | no | no |
| Truecolor + 256 colors | yes | yes | yes | yes | yes | yes | yes |
| Kitty graphics protocol | yes | yes | partial | yes | no | partial | partial (imgcat) |
| Kitty keyboard protocol | yes | yes | partial | yes | partial | partial | partial |
| Shell integration (prompt/cwd) | yes (bash/zsh/fish) | yes | yes (pwsh) | yes | no | yes | yes |
| Link detection | yes | yes | yes | yes | yes | yes | yes |
| Search in scrollback | yes | yes | yes | yes | yes | yes | yes |
| Selection copy / read-only paste guard | yes | yes | yes | yes | yes | yes | yes |
| Background opacity / glass | yes | yes (macOS/Linux) | yes | yes | yes | yes | yes |
| Font ligatures / OpenType features | yes | yes | yes | yes | no | yes | yes |
| Tab drag reordering | no (keybind/actions only) | yes (macOS) | yes | yes | no | yes | yes |
| Sessions / saved profiles | no | no | yes | yes (sessions) | no | yes (mux) | yes (profiles) |
| Broadcast input to panes | yes | no | yes | yes | no | yes | yes |
| Launch profiles + default profile | yes | no | yes | partial | partial | yes | yes |
| SSH host discovery + custom connections | yes | no | no | partial | no | yes | partial |
| Snippets / workflows | yes | no | no | no | no | no | no |
| Read-only mode | yes | no | partial | no | no | no | no |
| Focus mode | yes | no | yes | no | no | no | yes |
| Accent color presets | yes | yes | yes | no | yes | yes | yes |
| In-app capability catalog | yes | no | no | no | no | no | no |
| Background image | no | yes (macOS) | yes | yes | no | yes | yes |
| Sixel graphics | partial (parser) | yes | no | yes | no | yes | yes |
| Terminal Inspector | yes | yes | no | no | no | no | no |
| Accessibility / UIA | yes | partial | yes | partial | no | partial | partial |
| Auto-update (check/download/install) | yes | yes (macOS) | store | no | no | no | sparkle |
| Serial / SSH built-in | no | no | no | no | no | no | no |

"All competitors' features" is not literally achievable in one release; the table above is the
honest inventory. Missing rows are tracked as roadmap items in the README. See [RESEARCH.md](RESEARCH.md)
and the full per-feature inventory in [FEATURES.md](FEATURES.md) for the 2026 survey and sources
behind this release.
