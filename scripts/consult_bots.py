#!/usr/bin/env python3
"""Consult every Hermes bot profile for help on the Ghostty Blood build."""
import concurrent.futures, os, pathlib, subprocess, time

ROOT = pathlib.Path("/home/ubuntu/projects/ghostty-blood/bot-replies")
ROOT.mkdir(parents=True, exist_ok=True)

CTX = ("Context: we are building 'Ghostty Blood', a Ghostty-compatible terminal emulator for Windows "
       "written in Blood (the Blood language), on Blood's official ui.terminal + vt + pty stack "
       "(native Win32/D3D12 window, ConPTY). It already has: tabs, split panes, Quick Terminal drop-down, "
       "Ghostty config import, 300+ Ghostty themes, command palette, settings, shell integration, kitty "
       "graphics, notifications, clipboard/IME/accessibility. Answer in <=100 words. Be concrete. No tools needed.")

PROMPTS = {
 "cto": "Top 3 engineering risks and the ONE feature/process you would insist on for a solid v1.",
 "researcher": "From your knowledge: what are Ghostty's most-loved features, what is Ghostty's Windows status, and which 3 gaps must our Blood port close?",
 "ui-designer": "What must a Ghostty-like Windows terminal's chrome get exactly right: tab bar/titlebar, split borders, Quick Terminal, command palette? Give 3 specifics.",
 "ux-architect": "Name the awkward paths in a terminal (first run, Ghostty config import, shell exit, password prompt, resize, multi-tab) and the right handling for each, briefly.",
 "design-critic": "What smells of AI slop in terminal UI, settings screens and README screenshots, and what should we avoid?",
 "design-system": "Recommend a small token set (colors, spacing, type sizes, radii) for this terminal and how much to reuse from Blood ui.tokens.",
 "visual-brand": "Suggest an icon/brand direction for 'Ghostty Blood' that does not copy Ghostty's ghost artwork; specify palette and motif.",
 "brand-voice": "Suggest the product naming/tagline and the tone rules for the README.",
 "copy-writer": "Write a 25-word hero line and 3 short feature bullets for the README.",
 "docs-writer": "Give the exact README outline a stranger needs to build and run this on Windows and verify it works.",
 "editor": "Give the sharpest one-paragraph 'what this is' for the README and say what to cut.",
 "fact-checker": "List 5 claims about 'all Ghostty features' you would demand evidence for before publishing, and how to verify each.",
 "legal-drafter": "What attribution/licensing must a project derived from MIT-licensed Blood/bterm and branded Ghostty carry? Is the 'Ghostty' name OK to use? <=80 words, not legal advice.",
 "email-writer": "Write the 60-word release announcement to a developer friend who lives in the terminal.",
 "longform-writer": "One idea to make the terminal's story/README memorable without hype.",
 "narrative-writer": "One true-detail 'why we built this' angle for the README.",
 "paper-writer": "Which 4 metrics or design decisions should the README's technical report document to look credible?",
 "script-writer": "Write a 20-second demo script (screen actions + one voiceover line) showing off the terminal.",
 "social-writer": "One X/LinkedIn hook for launch and what visual would make developers stop scrolling.",
 "twitter-manager": "One launch post angle and the single feature most likely to get shared by devs.",
 "linkedin-manager": "One LinkedIn launch angle for a CTO audience, and what proof to include.",
 "portfolio-manager": "Which 3 artifacts should this project show in a portfolio/proof section?",
 "server-manager": "We cross-compile Blood from Linux aarch64 to x86_64-pc-windows-msvc with clang/lld-link/xwin; list the build/CI checks to run.",
 "shopper": "As a user advocate: why do people pick one terminal over another? Give 3 must-haves and 1 delight.",
}

def run_one(name: str, question: str) -> tuple[str, int, float]:
    out = ROOT / f"{name}.md"
    if out.exists() and out.stat().st_size > 40:
        return name, 0, 0.0
    prompt = f"{CTX}\n\nYour task ({name}): {question}"
    t0 = time.time()
    try:
        p = subprocess.run(["hermes", "-p", name, "-z", prompt], capture_output=True, text=True, timeout=420, cwd="/home/ubuntu")
        text = (p.stdout or "").strip()
        if p.returncode != 0 and not text:
            text = f"(failed rc={p.returncode}) {p.stderr.strip()[-500:]}"
    except subprocess.TimeoutExpired:
        text = "(timed out after 420s)"
    out.write_text(text + "\n")
    return name, p.returncode if 'p' in locals() else -1, time.time() - t0

t0 = time.time()
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as ex:
    futs = {ex.submit(run_one, n, q): n for n, q in PROMPTS.items()}
    for fut in concurrent.futures.as_completed(futs):
        name, rc, secs = fut.result()
        print(f"{name}: rc={rc} {secs:.0f}s", flush=True)
print(f"ALL DONE in {time.time()-t0:.0f}s")
