# Competitor research (2026)

This release started with a survey of what terminal users actually pick terminals for in 2026 and
which features separate the leaders. Sources consulted:

- terminal.ninja — *Best terminal emulators 2026, compared*
  (https://terminal.ninja/tools/best-terminal-emulators/)
- myxterm.org — *Terminals and SSH clients in late 2026: who is good at what*
  (https://myxterm.org/articles/terminals-and-ssh-clients-2026)
- blog.luminoid.dev — *Choosing a terminal emulator in 2026: Ghostty, iTerm2, Kitty, Alacritty,
  WezTerm* (https://blog.luminoid.dev/Terminal-Emulator-Comparison-2026/)
- Ghostty docs — *Features*, *About*, *Config reference (auto-update)*
  (https://ghostty.org/docs/features, https://ghostty.org/docs/config/reference)
- WezTerm — *Features* (https://wezterm.org/features.html)
- kitty — *Overview* (https://sw.kovidgoyal.net/kitty/overview/)
- iTerm2 — *Features* and 3.7 changelog (https://iterm2.com/features.html)
- Microsoft Learn — *What is Windows Terminal?* (https://learn.microsoft.com/en-us/windows/terminal/)
- Contour Terminal — *Features* (https://contour-terminal.org/features/)
- Warp — *Which terminal should you use for AI coding agents in 2026?*

## What the leaders do well

| Terminal | Signature strengths |
|---|---|
| **Ghostty** | Native GPU UI, fast, tabs/splits, Quick Terminal, themes, auto-update with `off`/`check`/`download` modes, Kitty graphics/keyboard, shell integration, config compatibility |
| **Windows Terminal** | Default on Windows; profiles for PowerShell/CMD/WSL; tab tear-out; broadcast input; persisted window layouts; quake mode; settings search |
| **WezTerm** | One Lua config across Windows/macOS/Linux; built-in multiplexer; SSH + serial; Kitty/iTerm2/Sixel images |
| **kitty** | Keyboard-first, remote control (`kitty @`), kittens, layouts, graphics/keyboard protocols, marks, multiple copy buffers |
| **Alacritty** | Minimal, very fast GPU renderer (no tabs/splits by design) |
| **iTerm2** | Deep macOS integration, tmux `-CC` control mode, profiles, hotkey window, shell integration, badges, captured output |
| **Warp** | Block-based command/output UI, AI command search, workflows, agents |
| **Contour** | Daemon sessions, profiles, read-only mode, vi-like input modes, restored sessions |

## Recurring themes that drove Antyam 0.1.0

1. **A terminal must feel finished** — status/brand continuity, cohesive themes, clean settings,
   and an About/update surface are table stakes for a premium feel. → New **Antyam Dark/Light**
   palettes, **status bar**, **About & Updates** tab, palette footer hints, new icon.
2. **Self-updating is expected** — Ghostty ships `auto-update = off|check|download`; users expect
   check → download → restart without visiting a website. → Background **update worker**,
   automatic install & relaunch, `--check-update` CLI.
3. **Broadcast input is the one power feature everyone asks for** — Windows Terminal, iTerm2 and
   kitty all provide it. → **Broadcast input** toggle across panes in the active tab.
4. **Profiles / sessions / tab tear-out are the big remaining gaps** across terminals — tracked in
   [COMPATIBILITY.md](COMPATIBILITY.md) roadmap (tab drag/tear-out, saved sessions/profiles,
   background images, full Sixel, tmux control mode, vi copy mode, SSH/serial, AI blocks).
5. **Distribution matters** — users want package-manager-grade installers, not bare binaries. →
   Windows **NSIS setup.exe + MSI**, Linux **.deb + tarball**, macOS **.dmg + .pkg + zip** with
   OS integration (PATH, shortcuts, Explorer context menu, `.desktop`, `x-terminal-emulator`).
6. **Size and startup matter** — `--opt s --lto thin` shrinks the Linux binary from 5.5 MiB to
   4.5 MiB; update checks are detached from the UI loop so startup never blocks on the network.

## Deliberately not shipped in this version

AI command blocks (Warp), tmux `-CC` integration (iTerm2), built-in SSH/serial (WezTerm), tab
tear-out (Windows Terminal), persisted session layouts, and background images require deeper
renderer/host work and are documented as the next roadmap rather than claimed as done.
