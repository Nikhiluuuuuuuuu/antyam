# Antyam feature inventory & competitor research

This is the complete feature map behind Antyam 0.1.0. It lists what every major terminal shipped in
late 2026, what Antyam implements today, and what remains on the roadmap. The same catalog is shown
inside the app under **Settings → Features**.

Research snapshot: 2026-12/2027-01. Sources: Ghostty *Features* and *1.3.0 release notes*;
Windows Terminal 1.25/1.26 feature guides and release notes; kitty *Overview*; WezTerm *Features*;
iTerm2 *Features* and 3.7 changelog; Warp *All Features*; Tabby README/reviews; Contour *Features*;
Alacritty *Features*; terminal.ninja, myxterm.org and devtoolreviews 2026 comparisons. Links are at
the bottom.

Legend: **yes** = shipped, **partial** = subset / platform-gated, **no** = absent, **—** = not
applicable by design. The last column is Antyam 0.1.0 (what this version actually ships).

## Tabs, windows and layout

| Feature | Ghostty | Windows Terminal | kitty | Alacritty | WezTerm | iTerm2 | Warp | Tabby | Contour | Antyam |
|---|---|---|---|---|---|---|---|---|---|---|
| Multiple windows | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** |
| Tabs | yes | yes | yes | no | yes | yes | yes | yes | yes | **yes** |
| Split panes / tree | yes | yes | yes | no | yes | yes | yes | yes | yes | **yes** |
| Split zoom / maximize pane | yes | yes | yes | — | yes | yes | yes | partial | partial | **yes** |
| Tab reorder (keyboard) | yes | yes | yes | — | yes | yes | yes | yes | yes | **yes** |
| Tab drag / tear-out | yes (macOS) | yes | yes | — | yes | yes | yes | yes | yes | **yes** (drag to reorder; no tear-out) |
| Tab colors / badges / rich content | partial | yes | yes | — | partial | yes (vertical tabs) | yes | yes | yes (badges) | partial (progress/unread) |
| Vertical tabs / workspace sidebar | no | no | no | no | partial | yes | no | no | yes | **yes** (tab sidebar) |
| Quick Terminal / drop-down hotkey | yes (macOS) | quake mode | no | no | no | hotkey window | no | no | yes | **yes** |
| Fullscreen | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** |
| Focus mode (hide chrome) | no | yes | no | no | no | yes | yes | no | no | **yes** |
| Read-only mode | no | read-only pane | no | no | no | no | no | no | yes | **yes** |
| Duplicate tab / reopen closed tab | no | yes (reopen) | yes | — | partial | yes | yes | yes | partial | **yes** |
| Close other tabs | no | yes | partial | — | partial | yes | partial | partial | partial | **yes** (idle tabs kept if running) |
| Saved sessions / layout restore | no | yes | yes (sessions) | no | yes (mux) | yes (restoration) | launch configs | profiles | persistent daemon | **yes** (tabs, splits, pane cwd; fresh shells; plus `[layouts]`) |
| Native vertical tabs | no | no | no | no | no | yes | no | no | workspace tree | no (roadmap) |

## Shells, profiles, hosts and input

| Feature | Ghostty | Windows Terminal | kitty | Alacritty | WezTerm | iTerm2 | Warp | Tabby | Contour | Antyam |
|---|---|---|---|---|---|---|---|---|---|---|
| Built-in shell profiles | partial | yes | partial | partial | partial | yes | partial | yes | yes | **yes** (PowerShell 7, Windows PowerShell, cmd, Git Bash, WSL, Bash, Zsh, Fish, POSIX sh, tmux) |
| Default profile selection | no | yes | partial | no | partial | yes | yes | yes | yes | **yes** |
| Custom launch profiles | yes (config) | yes | yes | yes | yes | yes | yes | yes | yes | **yes** (`[profiles]`) |
| SSH host discovery from `~/.ssh/config` | external | no | partial (kitten ssh) | no | yes (SSH domains) | partial (it2ssh) | no | yes | remote hosts | **yes** (Connections tab + palette) |
| Built-in SSH client | no | no | kitten ssh | no | yes | yes (it2ssh) | no | yes | remote hosts | no (launches `ssh`, roadmap) |
| SFTP / Telnet / serial client | no | no | no | no | serial only | no | no | SSH/SFTP/Telnet/serial | no | no (roadmap) |
| Encrypted credential vault / jump hosts | no (system ssh) | no | no | no | no | password manager | no | yes | partial | no (roadmap) |
| Broadcast input to panes | no | yes | yes | no | yes | yes | no | partial | no | **yes** |
| Saved snippets / workflows | no | no | no (kittens/remote) | no | no | no (triggers) | yes | no | no | **yes** (built-in + `[snippets]`) |
| Config hot reload | yes | partial | yes | no | yes | partial | no | no | yes | **yes** |
| Shell integration (prompt/cwd/exit) | yes | pwsh | yes | no | yes | yes | yes | partial | yes | **yes** (bash/zsh/fish) |
| Prompt jumping | yes | no | yes | no | yes | yes | no | no | yes | **yes** |
| Click-to-move cursor in prompt | yes (1.3) | no | no | no | no | no | yes | no | no | no (roadmap) |
| Command composer / multiline editor | no | no | no | no | no | yes | partial | no | no | no (roadmap) |
| Paste history | no | no | no | no | no | yes | yes | no | no | **yes** (palette) |
| Autocomplete / command search | no | no | no | no | no | yes (history) | yes | no | no | no (roadmap) |
| Command blocks (input + output grouped) | no | no | no | no | no | partial | yes (blocks) | no | yes (gutter/fold/sticky) | partial (prompt marks + inspector) |
| Vi input / copy mode | partial (key tables) | no | hints/remote | yes | yes | yes (copy mode) | vim editing | no | vi input modes | no (roadmap) |
| Hints mode (keyboard URLs/paths) | no | no | hints kitten | yes | yes | smart selection | no | no | yes | no (roadmap) |
| AI command suggestions / chat / agents | no | experimental chat | no | no | no | opt-in AI chat | yes (agent) | plugins | MCP/control API | no (roadmap) |
| Launch configurations | no | layout restore | sessions | no | workspaces | arrangements | yes | profiles | layouts | **yes** (`[layouts]` tabs) |

## Text, graphics and terminal protocols

| Feature | Ghostty | Windows Terminal | kitty | Alacritty | WezTerm | iTerm2 | Warp | Tabby | Contour | Antyam |
|---|---|---|---|---|---|---|---|---|---|---|
| GPU-accelerated rendering | yes (Metal/OpenGL) | yes (Atlas/D2D) | yes (OpenGL) | yes (OpenGL) | yes (OpenGL/WebGPU) | yes (Metal) | yes (Metal) | Electron/Web | yes | **yes** (D3D12 / Metal / wgpu) |
| 256-color + truecolor | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** |
| Ligatures / OpenType features | yes | yes | yes | no | yes | yes | yes | partial | yes | **yes** |
| Grapheme clustering / emoji / fallback | yes | yes | yes | partial | yes | yes | yes | partial | yes | **yes** |
| Underline styles (curly/dotted/dashed) | yes | yes | yes | partial | yes | yes | partial | partial | yes | **yes** |
| Kitty graphics protocol | yes | partial | yes | no | yes | iTerm2 protocol | partial | partial | yes | **yes** |
| iTerm2 inline images / imgcat | no | no | no | no | yes (imgcat) | yes | no | no | kitty/ReGIS | no (roadmap) |
| Sixel graphics | partial | no | yes | no | experimental | yes | no | partial | yes | partial (VT decoder) |
| ReGIS vector graphics | no | no | no | no | no | no | no | no | yes | no (roadmap) |
| Kitty keyboard protocol | yes | partial | yes | partial | partial | partial | partial | partial | yes | **yes** |
| Synchronized output (DEC 2026) | yes | yes | yes | yes | yes | partial | partial | partial | yes | **yes** |
| Bracketed paste & safe-paste prompt | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** |
| Mouse reporting (SGR/legacy) | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** |
| IME / compose | yes | yes | yes | partial | partial | yes | partial | partial | yes (ibus) | **yes** |
| Hyperlinks / URL detection | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** (OSC 8 + link detection) |
| Inline search / scrollback search | yes (1.3) | yes | yes | yes | yes | yes | yes | yes | yes | **yes** |
| Search bar match count / case toggle | yes | yes | yes | partial | partial | yes | partial | yes | yes | **yes** |
| Scrollback keyboard navigation | yes | yes | yes | yes (vi) | yes | yes (copy) | yes | yes | yes | **yes** (line/page/top/bottom) |
| Native overlay scrollbar | yes (1.3) | yes | yes | yes | yes | yes | yes | yes | yes | partial (mouse drag state) |
| Text reflow on resize | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** |
| Progress bar (OSC 9;4) | yes | yes | yes | no | no | no | no | no | yes | **yes** |
| Desktop / finish notifications | yes (1.3) | bell | yes (OSC 777/99) | no | yes | yes | yes | partial | yes | **yes** (OSC 9/777/99) |
| Shell prompt marks (OSC 133) | yes (1.3) | partial | yes | no | yes | yes | yes | no | yes | **yes** |
| Secure keyboard entry / password input | yes (macOS) | no | no | no | no | yes | no | no | no | **yes** (password-prompt detection) |
| Accessibility / UIA tree | partial | yes | partial | no | partial | partial | partial | partial | partial | **yes** |
| Terminal Inspector (renderer/VT debug) | no | no | no | no | no | no | no | no | no | **yes** |
| Bidi text layout | no | yes | no | no | no | partial | partial | partial | partial | partial |

## Appearance and customization

| Feature | Ghostty | Windows Terminal | kitty | Alacritty | WezTerm | iTerm2 | Warp | Tabby | Contour | Antyam |
|---|---|---|---|---|---|---|---|---|---|---|
| Built-in themes | 100s | yes | 100s | yes | yes | yes | yes | yes | schemes | **1,340** (Antyam + Ghostty bundle) |
| Custom theme editor / image palette | yes (config) | yes | yes | yes | yes | yes | yes (GUI) | yes | yes | partial (config + 1,340 picker) |
| Dark/light auto switching | yes | yes | yes | no | yes | yes | yes | yes | yes | **yes** |
| Accent color customization | no | yes | yes | no | yes | yes | yes | yes | yes | **yes** (9 live presets) |
| Fonts / size / line height / cell width | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** |
| Font ligatures & feature strings | yes | yes | yes | no | yes | yes | yes | yes | yes | **yes** |
| Background opacity / translucency | yes | yes (acrylic) | yes | yes | yes | yes | yes | yes | yes | **yes** |
| Background image | yes (macOS) | yes | yes | no | partial | yes | yes | yes | yes | **yes** (fit + opacity) |
| Padding controls | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** |
| Cursor style customization | yes | yes | yes | yes | yes | yes | yes | yes | yes | partial (shape from program; blink toggle) |
| Inactive pane dimming | yes | no | yes | no | yes | yes | yes | partial | yes | **yes** |
| Custom prompt / status bar components | no | partial | shell-side | no | shell-side | yes | yes | plugins | host status line | **yes** (status bar chips) |
| Hot-reload config | yes | no | yes | no | yes | partial | no | no | yes | **yes** |
| Keybinding customization / key tables | yes | yes | yes | yes | yes | yes | yes | yes | yes | **yes** (Ghostty names + overrides) |
| Keybinding GUI editor | no | yes | no | no | no | yes | partial | yes | no | partial (shortcut reference; edit in config) |
| Settings search | no | yes | no | no | no | yes | yes | yes | partial | no (roadmap) |
| Custom prompt builder | no | no | no | no | no | yes | yes | partial | partial | no (roadmap) |

## Platform integration, packaging and automation

| Feature | Ghostty | Windows Terminal | kitty | Alacritty | WezTerm | iTerm2 | Warp | Tabby | Contour | Antyam |
|---|---|---|---|---|---|---|---|---|---|---|
| Windows / Linux / macOS | macOS/Linux (Windows planned) | Windows | Linux/macOS | all | all + BSD | macOS | all | all | all + BSD | **yes** (all three) |
| Native OS installers | dmg/apt/brew | Store/MSIX | apt/dmg | packages | packages | dmg | dmg/apt/exe | exe/dmg/deb | packages | **yes** (NSIS setup + MSI + .deb + tar.gz + .dmg + .pkg + zip) |
| OS shell integration (shortcuts, context menu, PATH, file handler) | partial | yes | yes | partial | partial | yes | yes | yes | yes | **yes** |
| Auto-update | yes (macOS) | Store | no | no | no | Sparkle | yes | yes | packages | **yes** (background worker + install/relaunch) |
| Ghostty config import | — | no | no | no | no | no | no | no | no | **yes** |
| Ghostty `+list-*` CLI | yes | no | no | no | no | no | no | no | no | **yes** |
| Remote / WebSocket sessions | no | no | remote control | no | mux domains | no | no | plugins | remote hosts | **yes** (`--ws`) |
| Control API / scripting | AppleScript (macOS) | CLI `wt` | remote control (`kitty @`) | msg CLI | mux CLI | Python API | no | plugins | control API + MCP | partial (CLI commands, no running-instance API) |
| tmux control mode (`-CC`) | no | no | no | no | no | yes | no | no | bidirectional | no (roadmap) |
| Built-in multiplexer | no | no | no | no | yes | tmux integration | no | no | persistent daemon | no (roadmap) |
| Headless screenshots / demos | no | no | no | no | no | no | no | no | no | **yes** (`--demo --screenshot`) |
| Mobile / companion app | no | no | no | no | no | iTerm2 Buddy | no | no | no | no (roadmap) |

## Current totals for Antyam 0.1.0

- **192 tests pass** (`blood test`), `blood check` clean, 1,340 themes resolve, platform artifacts
  built by CI (Linux x86-64, Linux arm64 local, macOS arm64, Windows x64, Windows installers).
- **77 capabilities:** 56 Included, 6 Partial, 15 Roadmap (the live counts in Settings → Features).
- **Included:** tabs, splits, duplicate/reopen/close-other tabs, **tab drag reordering**, vertical
  tab sidebar, **saved sessions and split/cwd layout restore**, multiple windows, Quick Terminal,
  focus mode, read-only mode, fullscreen, scrollback search/navigation/copy/clear, prompt jumping,
  paste history, 1,340 themes, **Atelier design system** (warm obsidian/ember, custom vector icon
  set, flat editorial settings, unified Antyam Dark/Light), 9 accent colors, typography,
  opacity/glass, background images (cover/contain/stretch + opacity), profiles (built-in + custom +
  default), SSH host discovery + custom connections, snippets/workflows, launch layouts, command
  palette with dynamic entries, broadcast input, Kitty graphics/keyboard, truecolor, synchronized
  output, hyperlinks, IME, notifications, progress, shell integration, Accessibility, Terminal
  Inspector, self-updater, Ghostty import + `+` CLI, installers for all OSes, config hot reload,
  headless screenshots.
- **Partial:** Sixel decoding (no renderer upload), scrollbar overlay, bidi, cursor shape
  selection (protocol-driven; no config enum), command blocks (prompt marks + inspector only),
  keybinding GUI editing (config file + shortcut reference).
- **Roadmap (15):** built-in SFTP/Telnet/serial, encrypted vault, theme studio, custom prompt
  builder, vi copy mode, hints mode, autocomplete/composer, Instant Replay, semantic output
  selection, full Sixel, ReGIS, tmux control mode, running-instance control API, AI
  suggestions/agents, AppleScript/Python API, mobile companion.

## New capabilities added in this version

1. **Launch profiles** — platform shells + `[profiles]`, default-profile picker in Settings →
   Profiles, palette "New Tab: <profile>", used by new tabs/splits/windows/Quick Terminal.
2. **SSH discovery & connections** — parses `~/.ssh/config` Host aliases, merges `[connections]`,
   lists them in Settings → Connections and palette "Connect: <name>", opens `ssh` in a new tab.
3. **Snippets / workflows** — platform starter commands + `[snippets]`, listed in Settings →
   Snippets and palette "Snippet: <name>", run in a new tab at the current directory.
4. **Accent color system** — nine presets in Settings → Appearance, persisted as `accent_color`, live
   across tab bar, status bar, tabs, palette, switches, sliders, focus ticks and inspector.
5. **Read-only mode** — blocks typing, paste and mouse buttons while output and scrolling continue;
   status-bar chip + palette action.
6. **Focus mode** — hides the command bar and status bar; palette/F12/Cmd+Shift+F.
7. **Scrollback keyboard navigation** — line/page/top/bottom actions with Shift+PageUp/PageDown,
   Cmd+Home/End, Ctrl+Shift+Home/End.
8. **Tab recovery & cleanup** — Duplicate Tab, Reopen Closed Tab (last 12), Close Other Tabs
   (idle tabs; running tabs kept with a notice).
9. **Dynamic command palette** — open tabs, profiles, connections and snippets appear before the
   theme list; themes remain searchable.
10. **In-app capability catalog** — Settings → Features lists all 77 capabilities with Included/
    Partial/Roadmap status and quick actions.
11. **Atelier design system** — warm obsidian surfaces, parchment ink, ember accent, flat
    editorial settings without cards, a custom 24-grid stroke icon set drawn with canvas vectors on
    every host (no fallback glyphs), compact 40 pt command bar, unified warm Antyam Dark/Light
    terminal palettes, and flat status/navigation rails.
12. **Background images** — image-package decode (PNG/JPEG/WebP/GIF/BMP/PPM/QOI/TGA), GPU texture
    upload/release, file picker, opacity slider, cover/contain/stretch fit, panes dim to reveal.
13. **Vertical tab sidebar** — collapsible full-height tab rail with cwd captions, close buttons,
    new-tab action, sidebar action + command bar button.
14. **Paste history** — last 20 copied texts surfaced as `Paste: …` palette entries.
15. **Launch layouts** — `[layouts]` multi-tab configurations launched from the palette.
16. **Config extensions** — `accent_color`, `default_profile`, `restore_session`, `[profiles]`,
    `[connections]`, `[snippets]`, `[layouts]`, `background_image`, `background_image_opacity`,
    `background_image_fit` with TOML round-trip and serialized diffs.
17. **Tab drag reordering** — drag a tab with the pointer and release on another slot to reorder;
    click selection and keyboard Move Tab Left/Right still work.
18. **Saved sessions & layout restore** — saves the primary window's tabs, binary split tree and
    each pane's working directory to `session.tsv` beside the config on shutdown and every 30 s;
    restores them at launch with fresh shells in place. Toggle in Settings → Behavior
    (`restore_session`, on by default).
19. **Warm default themes** — Antyam Dark (obsidian `#12110F`, parchment `#F2ECE1`, ember
    `#FF6B4A`) and Antyam Light (warm paper `#F7F4EE`) now match the app chrome exactly.

## Sources

- Ghostty — Features: https://ghostty.org/docs/features · 1.3.0 release notes: https://ghostty.org/docs/install/release-notes/1-3-0
- Windows Terminal — feature guide: https://www.tutorialpedia.org/blog/windows-terminal-features/ · releases: https://github.com/microsoft/terminal/releases · Microsoft Learn: https://learn.microsoft.com/en-us/windows/terminal/
- kitty — Overview: https://sw.kovidgoyal.net/kitty/overview/ · docs: https://sw.kovidgoyal.net/kitty/
- WezTerm — Features: https://wezterm.org/features.html · multiplexing: https://wezterm.org/multiplexing.html · SSH: https://wezterm.org/ssh.html
- iTerm2 — Features: https://iterm2.com/features.html · 3.7 changelog: https://iterm2.com/downloads/stable/iTerm2-3_7_0.changelog
- Warp — All Features: https://www.warp.dev/all-features
- Tabby — repository: https://github.com/Eugeny/tabby · review: https://faun.dev/toolbox/tabby-terminal/review/
- Contour — Features: https://contour-terminal.org/features/ · sidebar: https://contour-terminal.org/sidebar/ · persistent sessions: https://contour-terminal.org/persistent-sessions/
- Alacritty — Features: https://fossies.org/linux/alacritty/docs/features.md
- 2026 comparisons — https://terminal.ninja/tools/best-terminal-emulators/ · https://myxterm.org/articles/terminals-and-ssh-clients-2026 · https://blog.luminoid.dev/Terminal-Emulator-Comparison-2026/ · https://www.devtoolreviews.com/reviews/ghostty-vs-iterm2-vs-kitty
