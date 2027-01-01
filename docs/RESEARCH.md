# Competitor research (deep dive, late 2026 → January 2027)

This release started with a survey of the terminal landscape in late 2026: what users pick
terminals for, which features each project treats as signature, and which gaps Antyam can close in
one version. The complete per-feature inventory is in [FEATURES.md](FEATURES.md); the same catalog
is visible inside the app under **Settings → Features**.

## Sources reviewed

- Ghostty — [Features](https://ghostty.org/docs/features), [1.3.0 release notes](https://ghostty.org/docs/install/release-notes/1-3-0) (scrollback search, native scrollbars, click-to-move prompt, command-finished notifications, key tables/chained keybinds)
- Windows Terminal — [2026 feature guide](https://www.tutorialpedia.org/blog/windows-terminal-features/), [releases](https://github.com/microsoft/terminal/releases), [Microsoft Learn](https://learn.microsoft.com/en-us/windows/terminal/) (profiles, panes, broadcast input, quake mode, tear-out, layout restore, redesigned settings)
- kitty — [Overview](https://sw.kovidgoyal.net/kitty/overview/) (layouts, sessions, remote control, kittens, scrolling shortcuts, graphics/keyboard protocols, hints)
- WezTerm — [Features](https://wezterm.org/features.html), [multiplexing](https://wezterm.org/multiplexing.html), [SSH](https://wezterm.org/ssh.html) (domains, mux, SSH, serial, imgcat, Sixel, Lua config)
- iTerm2 — [Features](https://iterm2.com/features.html), [3.7 changelog](https://iterm2.com/downloads/stable/iTerm2-3_7_0.changelog) (tmux `-CC`, status bar, vertical tabs, composer, SSH integration, Python API, session restoration, autocomplete, copy mode, paste history, Instant Replay, AI chat)
- Warp — [All Features](https://www.warp.dev/all-features) (blocks, AI agents, workflows, notebooks, Drive, rich history, launch configurations, markdown viewer, custom prompt/themes)
- Tabby — [repository](https://github.com/Eugeny/tabby), [2026 review](https://faun.dev/toolbox/tabby-terminal/review/) (SSH/SFTP/Telnet/serial, encrypted vault, profiles, plugins, jump hosts, port forwarding)
- Contour — [Features](https://contour-terminal.org/features/) (daemon persistent sessions, workspace sidebar, layouts, read-only mode, command blocks, vi/hint modes, Sixel/kitty/ReGIS, control API/MCP, Wasm extensions)
- Alacritty — [Features](https://fossies.org/linux/alacritty/docs/features.md) (vi mode, hints, semantic selection expansion, URL clicking, multi-window)
- 2026 comparisons — [terminal.ninja](https://terminal.ninja/tools/best-terminal-emulators/), [myxterm.org](https://myxterm.org/articles/terminals-and-ssh-clients-2026), [luminoid comparison](https://blog.luminoid.dev/Terminal-Emulator-Comparison-2026/), [devtoolreviews](https://www.devtoolreviews.com/reviews/ghostty-vs-iterm2-vs-kitty)

## What the leaders do well

| Terminal | Signature strengths | What we adopted |
|---|---|---|
| **Ghostty** | Native GPU UI, tabs/splits, Quick Terminal, themes, ligatures, Kitty protocols, config compatibility, auto-update, search, scrollbars, prompt click events, command-finished notifications | Theme bundle, config import, `+` CLI, search/find, updater, status notifications, focus on native performance |
| **Windows Terminal** | Profiles for every shell, broadcast input, tear-out tabs, quake mode, layout restore, settings UI, accessibility | Profiles + default profile, broadcast input, Quick Terminal/quake mode, shortcuts, accessible controls |
| **WezTerm** | Lua config across all OSes, built-in multiplexer, SSH/serial, image protocols | SSH host discovery + custom connections, configurable keybindings, imgcat-style images from terminal stack |
| **kitty** | Keyboard-first, remote control, layouts, kittens, sessions, scrollback pager, hints | Scrollback keyboard navigation, dynamic palette actions, Kitty graphics + keyboard protocols |
| **iTerm2** | Deep macOS integration, tmux `-CC`, profiles, hotkey window, vertical tabs, copy mode, paste history, Python API | Profiles, hotkey window, focus/read-only modes, rich status chips |
| **Warp** | Blocks, AI suggestions/agents, workflows, Drive, command search, launch configurations | Snippets/workflows library + dynamic command palette; AI remains roadmap |
| **Tabby** | SSH/SFTP/Telnet/serial, encrypted vault, profiles, plugins | SSH config discovery + connections tab; native SFTP/serial remains roadmap |
| **Contour** | Daemon sessions, sidebar, layouts, read-only, command blocks, vi/hint modes, MCP | Read-only mode, focus mode, profiles, status/feature catalog |
| **Alacritty** | Minimal fast renderer, vi mode, hints | Fast renderer and scrollback actions; vi copy/hints remain roadmap |

## What we shipped in this version

1. **Launch profiles + default profile** — built-in platform shells and custom `[profiles]`,
   picker in Settings → Profiles, palette “New Tab: …”, default applied to new tabs, splits,
   windows and Quick Terminal.
2. **SSH host discovery + connections** — `~/.ssh/config` parser (concrete Host aliases, wildcard/
   negated entries skipped, case-insensitive dedupe), `[connections]` merge, Settings →
   Connections list with Connect buttons, palette “Connect: …”, opens `ssh` in a new tab.
3. **Snippets / workflows** — platform starter commands (git, disk, processes, ports, Python HTTP
   server on Unix; PowerShell equivalents on Windows) plus `[snippets]`, Settings → Snippets and
   palette “Snippet: …”, runs in a new tab at the current directory.
4. **Read-only mode** — blocks keys/IME/paste/mouse buttons while output, scrolling and copy work;
   status-bar chip and palette action.
5. **Focus mode** — hides the command bar and status bar for distraction-free work; `F12` /
   `Cmd+Shift+F`.
6. **Scrollback keyboard navigation** — line/page/top/bottom actions with Shift+PageUp/PageDown and
   Cmd/Ctrl+Shift+Home/End defaults.
7. **Tab recovery & cleanup** — Duplicate Tab, Reopen Closed Tab (last 12 with cwd + command), Close
   Other Tabs (idle tabs closed, running tabs kept with a notice).
8. **Accent color presets** — nine live colors persisted as `accent_color`, applied through tabs,
   command bar, status bar, palette, switches, sliders, focus ticks and inspector.
9. **Dynamic command palette** — open tabs, profiles, connections and snippets listed ahead of the
   1,340-theme catalog.
10. **In-app capability catalog** — Settings → Features lists all 75 capabilities with Included /
    Partial / Roadmap status, counts and quick-action buttons.
11. **Premium chrome refresh** — always-visible unified command bar with brand mark, accent-tinted
    gradients, active-tab gradient, gradient status bar, new sidebar icons/tabs, and polished
    palette/profile/connection/snippet layouts.
12. **Config and CLI extensions** — TOML round-trip for `accent_color`, `default_profile`,
    `[profiles]`, `[connections]`, `[snippets]`; `--headless-mode profiles|connections|snippets|features`
    for screenshot verification.

## New features that remain on the roadmap

- Tab drag reordering and tear-out; saved sessions/layout restore; native vertical tabs.
- Full Sixel renderer upload, ReGIS vector graphics, overlay scrollbar visuals.
- Vi copy mode, hints mode, composer, autocomplete, paste history, Instant Replay.
- Background images, theme studio, custom prompt builder, cursor-shape settings.
- Native SFTP/Telnet/serial, encrypted vault, launch configurations.
- tmux `-CC` control mode, running-instance control API, AppleScript/Python API, mobile companion.
- AI command suggestions, chat and agent mode.

These are listed as **Roadmap** in Settings → Features and in [FEATURES.md](FEATURES.md); they are
not claimed as implemented in v0.1.0.
