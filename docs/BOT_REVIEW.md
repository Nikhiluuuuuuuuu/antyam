# Bot review — 24 Hermes bots consulted

Every bot profile on this machine was asked a short, role-specific question about Ghostty Blood:
`brand-voice, copy-writer, cto, design-critic, design-system, docs-writer, editor, email-writer,
fact-checker, legal-drafter, linkedin-manager, longform-writer, narrative-writer, paper-writer,
portfolio-manager, researcher, script-writer, server-manager, shopper, social-writer,
twitter-manager, ui-designer, ux-architect, visual-brand`. Verbatim replies are in
`bot-replies/<name>.md`; the prompts and runner are in `scripts/consult_bots.py`.

## What they agreed on

- **The single best feature: Quick Terminal.** The shopper called it "the delight … the feature
  people screenshot and tell friends about"; twitter-manager and ui-designer said the same, with
  ui-designer specifying "slides from the top edge, full width, over the screen, not a window."
  **Adopted:** Quick Terminal now defaults to a full-width top drop-down with Ghostty's
  `quick-terminal-position` (top/bottom/left/right/center) and `quick-terminal-size` (% of screen)
  instead of the old centered 68%×45% panel; it still autohides on blur and toggles from the
  configured global hotkey.
- **Don't claim "all Ghostty features".** fact-checker: "'All' is the claim I'd fail first.
  Parity needs a named upstream version." brand-voice: say "Ghostty-compatible", never "full" or
  "drop-in". **Adopted:** README has an explicit "What Ghostty-compatible means" section listing
  gaps, the theme source is pinned to a dated Ghostty theme release, and the 1,340 count is
  checked in `scripts/conformance.sh`.
- **Ship a conformance gate.** cto: "a conformance suite in CI — replay Ghostty's VT test corpus
  plus exported real sessions through ConPTY … the only thing that makes 'Ghostty-compatible' a
  checkable claim." researcher listed VT conformance, ConPTY limits and font shaping as the three
  gaps. **Adopted (partly):** added `conformance_tests.blood` (5 protocol-level replay tests),
  `scripts/conformance.sh`, and `scripts/verify.sh`; recorded-ConPTY-trace corpus and a Windows CI
  runner remain follow-ups.
- **README honesty and structure.** docs-writer's outline (what this is → requirements → build →
  run → verify → troubleshooting → not yet supported) became the README structure. editor and
  copy-writer lines are used almost verbatim ("A Ghostty-compatible terminal for Windows, written
  in Blood…"). **Adopted.**
- **Branding legal hygiene.** legal-drafter: ship Blood's and bterm's MIT notices, list changes,
  and treat "Ghostty Blood" as a compatibility description rather than an endorsement. **Adopted:**
  `NOTICE.md` carries both MIT licenses and the changes list; README and VERSIONINFO state
  non-affiliation; the product name remains "Ghostty Blood" per the request (trademark clearance
  is flagged as a follow-up, not legal advice).
- **Original icon, not Ghostty's ghost.** visual-brand: "a block cursor with its top edge pinched
  to a point, so it reads as a blood drop … Arterial #C8202F on Ink #101114." **Adopted:**
  `scripts/gen_icon.py` → `assets/ghostty.ico` (multi-size) and `assets/icon-256.png`; embedded
  in the Windows PE.

## Other useful advice, and what happened to it

| Bot | Advice | Status |
|---|---|---|
| ui-designer | Tab bar and titlebar as one row; 1 px split hairline; palette as centred sheet; Quick Terminal from top edge full width | Quick Terminal adopted; chrome already follows a one-row titlebar/tab strip and hairlines in bterm; not reworked further |
| ux-architect | First run opens one live shell, no wizard; import shows a diff and backs up; password prompts block paste/palette; exit banner with restart; reflow on resize | First run, password handling, exit banner and reflow already exist; import confirmation + `.bak` exist, **diff-before-import is not implemented** (README mentions confirmation/backup only) |
| design-critic | No rounded web chrome, gradient prompts, emoji, fake traffic lights, or "AI-powered" copy; show real unedited screenshots | Followed in README wording and screenshots (real headless captures, no mockups) |
| design-system | Terminal-native tokens (bg/fg/cursor/ANSI 0–15) from the loaded theme; reuse Blood ui.tokens spacing/radii/motion | bterm's theme-driven `ChPalette` and `ui.tokens` remain the token system; no new token layer |
| researcher | Ghostty is macOS/Linux only; close VT conformance, ConPTY, GPU/font-shaping gaps | README states this; conformance corpus added; ConPTY-on-hardware and shaping parity remain unverified here |
| server-manager | Verify PE machine 0x8664, imports, no missing DLLs; CI with Wine/Windows runner | PE machine, subsystem, imports and resources verified; **not run under Wine/Windows yet** |
| fact-checker | Count pinned upstream theme files, test config import on real configs, kitty protocol tests | Theme count is real (1,298 + 42); import has unit tests but not a corpus of real-world configs; kitty graphics exercised by ui.terminal's own tests + conformance imports |
| paper-writer / portfolio-manager / linkedin-manager | Publish benchmarks, a compat proof artifact, support matrix | Not done: no benchmarks or recorded demo video; README includes a support-matrix-style gaps list instead |
| social-writer / twitter-manager / script-writer / email-writer | Launch angle around config import; 20-second demo script; no hype | Not performed (no external posting); demo script ideas left in `bot-replies/` |
| longform-writer / narrative-writer / editor / brand-voice | Lead with "your Ghostty setup survives"; plain tone | README lead and tone follow this |
| legal-drafter | Attribution, changes file, name caveat | `NOTICE.md`, `LICENSE`, README non-affiliation note |
| design-critic / ux-architect | 412 px phone focus | Not applicable to a native desktop terminal; no mobile surface |
| shopper | Instant launch, rock-solid TUI correctness, portable config, Quick Terminal delight | Quick Terminal upgraded; startup/latency and TUI correctness covered by tests but not benchmarked on Windows |
| email-writer / copy-writer / brand-voice | Short hero, 3 bullets, 60-word announcement | Hero and bullets in README; announcement draft in `bot-replies/email-writer.md` |

## Bot replies index

| Bot | One-line takeaway |
|---|---|
| cto | Conformance harness in CI is the thing to insist on |
| researcher | Ghostty is macOS/Linux; VT conformance, ConPTY, shaping are the gaps |
| shopper | Must-haves: launch speed, TUI correctness, portable config; delight: Quick Terminal |
| ui-designer | One-row tab/titlebar, hairline split borders, Quick Terminal top-edge full width |
| ux-architect | Live shell first run; import diff + backup; password prompt hardening; reflow |
| design-critic | Avoid web chrome, decorative badges, fake traffic lights, AI-slop copy |
| design-system | Theme-derived role tokens + ANSI 0–15; reuse ui.tokens spacing/radii/motion |
| visual-brand | Blood-drop block cursor mark, Arterial #C8202F on Ink #101114 |
| brand-voice | "A Ghostty-compatible terminal for Windows, built on Blood." |
| copy-writer | Hero + 3 bullets centered on config import and Quick Terminal |
| docs-writer | README outline: what, requirements, build, run, verify, troubleshooting, gaps |
| editor | Lead with the real stack; move palette/settings to a features table |
| fact-checker | Don't claim "all"; pin theme counts; verify config keys; test kitty for real |
| legal-drafter | MIT notices + changes file; Ghostty name is an endorsement/trademark risk |
| server-manager | PE checks, imports, deterministic build, CI with Wine/Windows runner |
| twitter-manager | Hook: "Ghostty on Windows, without WSL or Electron"; shareable = config import |
| linkedin-manager | Angle: one config standard across machines; publish support matrix |
| social-writer | Uncut screen recording of real typing, theme cycle, split, Quick Terminal |
| portfolio-manager | Compat proof, benchmark table, 20-second capture |
| paper-writer | Measure startup, latency, throughput, config coverage, fail-closed import |
| script-writer | 20-second demo: shell → split → Quick Terminal → theme from palette |
| email-writer | 60-word release note to a terminal-dwelling friend |
| longform-writer | Lead with the reader's own Ghostty config surviving the move |
| narrative-writer | "Bring your Ghostty setup to Windows without starting over" |
