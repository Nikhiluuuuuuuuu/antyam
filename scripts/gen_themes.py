#!/usr/bin/env python3
"""Regenerate themes.blood with the curated bterm themes plus the full Ghostty theme pack.

Usage: python3 scripts/gen_themes.py [GHOSTTY_THEMES_DIR]

GHOSTTY_THEMES_DIR defaults to the extracted Ghostty themes release
(ghostty-themes-release-20261221-150527-81b7607): a directory of
`palette = N=#rrggbb`, `background = #rrggbb`, ... files named after the theme.
Curated themes come from the existing themes.blood so their hand-tuned
selection alphas and match highlights are preserved.
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
THEMES_FILE = os.path.join(ROOT, "themes.blood")
DEFAULT_DIR = os.path.expanduser("~/.hermes/cache/scratch/ghostty-themes/ghostty")

CURATED_COUNT = 42
PALETTE_SLOTS = 40  # indexes 2..41


def parse_theme(path):
    vals, pal = {}, {}
    with open(path, errors="ignore") as f:
        for line in f:
            m = re.match(r"\s*palette\s*=\s*(\d+)\s*=\s*(#[0-9a-fA-F]{6})", line)
            if m:
                pal[int(m.group(1))] = int(m.group(2)[1:], 16)
                continue
            m = re.match(r"\s*([a-z-]+)\s*=\s*(#[0-9a-fA-F]{6})", line)
            if m:
                vals[m.group(1)] = int(m.group(2)[1:], 16)
    if len(pal) != 16 or "background" not in vals or "foreground" not in vals:
        return None
    return vals, pal


def blend(a, b, t):
    out = 0
    for shift in (16, 8, 0):
        ca = (a >> shift) & 0xFF
        cb = (b >> shift) & 0xFF
        out |= round(ca * (1.0 - t) + cb * t) << shift
    return out


def luma(v):
    return 299 * ((v >> 16) & 0xFF) + 587 * ((v >> 8) & 0xFF) + 114 * (v & 0xFF)


def spec_block(name, sel_alpha, base, ansi, comment=None):
    def hx(v):
        return "0x%06x" % v
    lines = []
    lines.append("    BtThemeSpec { sel_alpha: %s, // %s" % (
        ("%.2f" % sel_alpha), comment or name))
    lines.append("        base: [%s]," % ", ".join(hx(v) for v in base))
    lines.append("        ansi: [%s," % ", ".join(hx(v) for v in ansi[:8]))
    lines.append("               %s]," % ", ".join(hx(v) for v in ansi[8:]))
    lines.append("    },")
    return "\n".join(lines)


def main():
    src_dir = sys.argv[1] if len(sys.argv) > 1 else DEFAULT_DIR
    text = open(THEMES_FILE).read()

    m_names = re.search(r"priv const BT_THEME_NAMES: \[str; 42\] = \[\n(.*?)\n\]", text, re.S)
    curated_names = re.findall(r'"([^"]*)"', m_names.group(1))
    assert len(curated_names) == CURATED_COUNT, len(curated_names)

    m_dark = re.search(r"priv const BT_THEME_IS_DARK: \[bool; 42\] = \[\n(.*?)\n\]", text, re.S)
    curated_dark = [line.strip().startswith("true") for line in m_dark.group(1).splitlines() if line.strip()]

    m_pal = re.search(r"priv const BT_THEME_PALETTES: \[BtThemeSpec; 40\] = \[\n(.*?)\n\]\n", text, re.S)
    curated_blocks = re.findall(r"    BtThemeSpec \{.*?\n    \},", m_pal.group(1), re.S)
    assert len(curated_blocks) == PALETTE_SLOTS, len(curated_blocks)

    curated_lower = {n.lower() for n in curated_names}
    ghost = []
    for fn in sorted(os.listdir(src_dir)):
        if fn.lower() in curated_lower:
            continue
        parsed = parse_theme(os.path.join(src_dir, fn))
        if parsed is None:
            continue
        vals, pal = parsed
        bg = vals["background"]
        fg = vals["foreground"]
        cursor = vals.get("cursor-color", fg)
        cursor_text = vals.get("cursor-text", bg)
        sel_bg = vals.get("selection-background", blend(bg, fg, 0.30))
        base = [
            fg, bg, cursor, cursor_text, sel_bg,
            blend(bg, pal[3], 0.35), blend(bg, pal[3], 0.60), pal[4],
        ]
        ansi = [pal[i] for i in range(16)]
        is_dark = luma(bg) < luma(fg)
        ghost.append((fn, is_dark, base, ansi))

    total = CURATED_COUNT + len(ghost)
    names = curated_names + [g[0] for g in ghost]
    darks = curated_dark + [g[1] for g in ghost]

    names_body = "\n".join('    "%s",' % n for n in names)
    new_names = "priv const BT_THEME_NAMES: [str; %d] = [\n%s\n]" % (total, names_body)

    dark_lines = []
    for i, d in enumerate(darks):
        label = names[i]
        dark_lines.append("    %s // %s" % ("true, " if d else "false,", label))
    new_dark = "priv const BT_THEME_IS_DARK: [bool; %d] = [\n%s\n]" % (total, "\n".join(dark_lines))

    ghost_blocks = [spec_block(g[0], 0.55, g[2], g[3]) for g in ghost]
    pal_body = "\n".join(curated_blocks + [""] + ghost_blocks)
    new_pal = "priv const BT_THEME_PALETTES: [BtThemeSpec; %d] = [\n%s\n]\n" % (
        PALETTE_SLOTS + len(ghost), pal_body)

    # Replace back-to-front so earlier match offsets stay valid.
    text = text[:m_pal.start()] + new_pal + text[m_pal.end():]
    text = text[:m_dark.start()] + new_dark + text[m_dark.end():]
    text = text[:m_names.start()] + new_names + text[m_names.end():]

    # --- doc comments ---
    text = text.replace("/// Canonical display names for the 42 built-in terminal themes.",
                        "/// Canonical display names for the %d bundled terminal themes: %d curated themes first\n/// (Blood Dark, Blood Light, then the bterm catalog), followed by %d Ghostty themes\n/// (Ghostty themes release 2026-12-21, minus names already in the curated set)." % (
                            total, CURATED_COUNT, len(ghost)))
    text = text.replace("/// Palettes for `BT_THEME_NAMES[2..42]`, indexed by `theme_idx - 2`.",
                        "/// Palettes for `BT_THEME_NAMES[2..%d]`, indexed by `theme_idx - 2`." % total)
    text = text.replace("/// Looks up one of the 42 built-in themes by ASCII-trimmed, ASCII case-insensitive name.",
                        "/// Looks up one of the %d bundled themes by ASCII-trimmed, ASCII case-insensitive name." % total)

    open(THEMES_FILE, "w").write(text)
    print("themes.blood: %d curated + %d ghostty = %d themes" % (
        CURATED_COUNT, len(ghost), total))


if __name__ == "__main__":
    main()
