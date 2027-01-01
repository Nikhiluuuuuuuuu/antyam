# Compatibility

Ghostty Blood aims to be a drop-in daily terminal: Ghostty-compatible config and CLI,
Ghostty's bundled theme set, full VT processing, and shell integration for the common
interactive shells. This page records what is verified today and what is not.

## Operating systems

| Platform | Build path | Status |
|---|---|---|
| Windows 10/11 (x64) | `scripts/build-windows.sh` (cross-build) or native `blood build --release`; GUI subsystem, D3D12 + DirectWrite, ConPTY | PE verified (headers, subsystem, imports, icon, version resource); native CI build + 173 tests pass on `windows-latest`; not launched interactively here |
| Linux (x64 / arm64) | `scripts/verify.sh`, `scripts/package-linux.sh` | Built, tested (173 tests), screenshotted headlessly on aarch64; x86-64 build + tests pass in CI |
| macOS (Apple Silicon) | `scripts/build-macos.sh`, `packaging/macos/install.sh` | Built, tested and bundled as `.app` by CI on `macos-latest`; not launched here |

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

| Feature | Ghostty Blood | Ghostty | Windows Terminal | kitty | Alacritty | WezTerm | iTerm2 |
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
| Broadcast input to panes | no | no | yes | yes | no | yes | yes |
| Background image | no | yes (macOS) | yes | yes | no | yes | yes |
| Sixel graphics | partial (parser) | yes | no | yes | no | yes | yes |
| Terminal Inspector | yes | yes | no | no | no | no | no |
| Accessibility / UIA | yes | partial | yes | partial | no | partial | partial |
| Serial / SSH built-in | no | no | no | no | no | no | no |

"All competitors' features" is not literally achievable in one release; the table above is the
honest inventory. Missing rows are tracked as roadmap items in the README.
