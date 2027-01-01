#!/usr/bin/env python3
"""Generate the Antyam brand assets.

Design: a deep-ink squircle plate with a soft ember glow and a bold geometric "A"
monogram built from rounded terminal strokes in an ember-red gradient.
Writes:
  assets/icon-256.png, icon-512.png, icon-1024.png
  assets/antyam.ico   (multi-size Windows icon, 16..256)
  assets/antyam.icns  (macOS icon, PNG-based 16..1024)
  assets/social-preview.png (1280x640 GitHub banner)
"""
import io
import os
import struct
from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS = os.path.join(ROOT, "assets")
S = 1024
INK_TOP = (31, 34, 44)
INK_BOTTOM = (8, 9, 13)
EMBER_TOP = (255, 138, 102)
EMBER_MID = (240, 74, 60)
EMBER_BOTTOM = (150, 16, 30)
FONT_BOLD = "/usr/share/fonts/opentype/inter/Inter-Bold.otf"
FONT_MED = "/usr/share/fonts/opentype/inter/Inter-Medium.otf"
FONT_REG = "/usr/share/fonts/opentype/inter/Inter-Regular.otf"


def vertical_gradient(size, stops):
    """Vertical gradient through [(t, (r,g,b)), ...] stops."""
    w, h = size
    strip = Image.new("RGB", (1, h))
    p = strip.load()
    for y in range(h):
        t = y / max(1, h - 1)
        for i in range(len(stops) - 1):
            t0, c0 = stops[i]
            t1, c1 = stops[i + 1]
            if t <= t1 or i == len(stops) - 2:
                u = 0.0 if t1 == t0 else max(0.0, min(1.0, (t - t0) / (t1 - t0)))
                p[0, y] = tuple(round(c0[k] * (1 - u) + c1[k] * u) for k in range(3))
                break
    return strip.resize((w, h), Image.BILINEAR)


def rounded_mask(size, radius):
    m = Image.new("L", (size, size), 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, size - 1, size - 1], radius=radius, fill=255)
    return m


def thick_line(mask_draw, p0, p1, width, fill=255):
    """Line with circular round caps."""
    mask_draw.line([p0, p1], fill=fill, width=width)
    r = width // 2
    for (x, y) in (p0, p1):
        mask_draw.ellipse([x - r, y - r, x + r, y + r], fill=fill)


def draw_mark_masks():
    """Return (chevron_mask, cursor_mask) for the terminal prompt mark."""
    chev = Image.new("L", (S, S), 0)
    cd = ImageDraw.Draw(chev)
    p0 = (296, 306)
    p1 = (548, 512)
    p2 = (296, 718)
    thick_line(cd, p0, p1, 116)
    thick_line(cd, p1, p2, 116)
    # Ensure a smooth outer join at the apex.
    cd.ellipse([p1[0] - 58, p1[1] - 58, p1[0] + 58, p1[1] + 58], fill=255)

    cur = Image.new("L", (S, S), 0)
    ImageDraw.Draw(cur).rounded_rectangle([642, 286, 758, 738], radius=46, fill=255)
    return chev, cur


def draw_app_icon():
    canvas = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    plate_mask = rounded_mask(S, 228)
    plate = vertical_gradient((S, S), [(0.0, INK_TOP), (0.55, (16, 18, 25)), (1.0, INK_BOTTOM)]).convert("RGBA")

    # Two-tone atmospheric glow: ember low-left, cool indigo high-right.
    glow = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    gd = ImageDraw.Draw(glow)
    gd.ellipse([120, 420, 760, 1000], fill=(240, 72, 48, 104))
    gd.ellipse([470, 40, 1060, 560], fill=(64, 96, 220, 54))
    glow = glow.filter(ImageFilter.GaussianBlur(120))
    plate = Image.alpha_composite(plate, Image.composite(glow, Image.new("RGBA", (S, S), (0, 0, 0, 0)), plate_mask))

    # Glass sheen sweep across the upper third.
    sheen = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    ImageDraw.Draw(sheen).polygon([(0, 0), (1024, 0), (1024, 230), (0, 470)], fill=(255, 255, 255, 16))
    sheen = sheen.filter(ImageFilter.GaussianBlur(40))
    plate = Image.alpha_composite(plate, Image.composite(sheen, Image.new("RGBA", (S, S), (0, 0, 0, 0)), plate_mask))
    canvas.paste(plate, (0, 0), plate_mask)

    # Layered rim: outer dark seat, inner light edge, fine top highlight.
    rim = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    rd = ImageDraw.Draw(rim)
    rd.rounded_rectangle([6, 6, S - 7, S - 7], radius=224, outline=(0, 0, 0, 110), width=8)
    rd.rounded_rectangle([14, 14, S - 15, S - 15], radius=218, outline=(255, 255, 255, 40), width=5)
    canvas = Image.alpha_composite(canvas, Image.composite(rim, Image.new("RGBA", (S, S), (0, 0, 0, 0)), plate_mask))

    chev_mask, cur_mask = draw_mark_masks()
    mark_mask = Image.new("L", (S, S), 0)
    mark_mask.paste(chev_mask, (0, 0), chev_mask)
    mark_mask.paste(cur_mask, (0, 0), cur_mask)

    # Soft ember bloom under the mark.
    bloom = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    bloom.paste((255, 90, 50, 120), (0, 0), mark_mask.filter(ImageFilter.GaussianBlur(46)))
    canvas = Image.alpha_composite(canvas, bloom)

    # Drop shadow.
    shadow = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    shadow.paste((0, 0, 0, 150), (0, 30), mark_mask.filter(ImageFilter.GaussianBlur(26)))
    canvas = Image.alpha_composite(canvas, shadow)

    # Chevron: ember gradient + glossy upper-left edge + deep lower shade.
    chev_fill = vertical_gradient((S, S), [(0.0, (255, 164, 112)), (0.45, (250, 86, 56)), (1.0, (178, 22, 34))]).convert("RGBA")
    chev_hl = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    chd = ImageDraw.Draw(chev_hl)
    chd.line([(292, 300), (536, 506)], fill=(255, 255, 255, 72), width=24)
    chd.line([(536, 518), (292, 722)], fill=(255, 220, 200, 36), width=16)
    chev_hl = chev_hl.filter(ImageFilter.GaussianBlur(10))
    chev_fill = Image.alpha_composite(chev_fill, Image.composite(chev_hl, Image.new("RGBA", (S, S), (0, 0, 0, 0)), chev_mask))
    canvas = Image.alpha_composite(canvas, Image.composite(chev_fill, Image.new("RGBA", (S, S), (0, 0, 0, 0)), chev_mask))

    # Cursor block: warm porcelain gradient with a crisp inner edge.
    cur_fill = vertical_gradient((S, S), [(0.25, (255, 250, 245)), (0.8, (255, 224, 204))]).convert("RGBA")
    cur_shade = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    ImageDraw.Draw(cur_shade).rounded_rectangle([642, 592, 758, 738], radius=40, fill=(80, 20, 10, 46))
    cur_shade = cur_shade.filter(ImageFilter.GaussianBlur(18))
    cur_fill = Image.alpha_composite(cur_fill, Image.composite(cur_shade, Image.new("RGBA", (S, S), (0, 0, 0, 0)), cur_mask))
    canvas = Image.alpha_composite(canvas, Image.composite(cur_fill, Image.new("RGBA", (S, S), (0, 0, 0, 0)), cur_mask))

    # Fine highlight line on the cursor block.
    cur_hl = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    ImageDraw.Draw(cur_hl).rounded_rectangle([656, 300, 676, 720], radius=10, fill=(255, 255, 255, 130))
    cur_hl = cur_hl.filter(ImageFilter.GaussianBlur(3))
    canvas = Image.alpha_composite(canvas, Image.composite(cur_hl, Image.new("RGBA", (S, S), (0, 0, 0, 0)), cur_mask))

    return canvas


def write_icns(path, sizes):
    types = ["icp4", "icp5", "icp6", "ic07", "ic08", "ic09", "ic10"]
    blobs = []
    for t, sz in zip(types, sizes):
        buf = io.BytesIO()
        sz.save(buf, format="PNG")
        data = buf.getvalue()
        blobs.append(t.encode("ascii") + struct.pack(">I", len(data) + 8) + data)
    total = 8 + sum(len(b) for b in blobs)
    with open(path, "wb") as f:
        f.write(b"icns" + struct.pack(">I", total))
        for b in blobs:
            f.write(b)


def draw_banner(icon_1024):
    W, H = 1280, 640
    bg = vertical_gradient((W, H), [(0.0, (20, 22, 30)), (1.0, (7, 8, 11))]).convert("RGBA")
    glow = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    ImageDraw.Draw(glow).ellipse([740, 60, 1340, 640], fill=(224, 64, 48, 76))
    glow = glow.filter(ImageFilter.GaussianBlur(140))
    bg = Image.alpha_composite(bg, glow)

    icon = icon_1024.resize((300, 300), Image.LANCZOS)
    bg.alpha_composite(icon, (82, 170))

    def fitted(text, path, start_size, max_width):
        size = start_size
        while size > 14:
            font = ImageFont.truetype(path, size)
            if ImageDraw.Draw(Image.new("RGB", (8, 8))).textlength(text, font=font) <= max_width:
                return font
            size -= 1
        return ImageFont.truetype(path, size)

    x = 438
    max_text = W - x - 48
    f_title = fitted("Antyam", FONT_BOLD, 118, max_text)
    f_sub = fitted("A fast, premium terminal for Windows, Linux & macOS.", FONT_MED, 34, max_text)
    f_small = fitted("Written in Blood  ·  1,340 themes  ·  tabs, splits & Quick Terminal", FONT_REG, 24, max_text)
    f_pill = ImageFont.truetype(FONT_REG, 24)

    d = ImageDraw.Draw(bg)
    d.text((x, 168), "Antyam", font=f_title, fill=(247, 248, 250, 255))
    d.text((x + 4, 316), "A fast, premium terminal for Windows, Linux & macOS.",
           font=f_sub, fill=(198, 203, 213, 255))
    d.text((x + 4, 368), "Written in Blood  ·  1,340 themes  ·  tabs, splits & Quick Terminal",
           font=f_small, fill=(150, 156, 170, 255))
    d.rounded_rectangle([x + 4, 426, x + 272, 480], radius=27, fill=(224, 58, 44, 240))
    d.text((x + 28, 438), "v0.1.0  ·  MIT", font=f_pill, fill=(255, 255, 255, 255))
    bg.convert("RGB").save(os.path.join(ASSETS, "social-preview.png"))


def main():
    os.makedirs(ASSETS, exist_ok=True)
    icon_1024 = draw_app_icon().resize((1024, 1024), Image.LANCZOS)
    icon_1024.save(os.path.join(ASSETS, "icon-1024.png"))
    icon_1024.resize((512, 512), Image.LANCZOS).save(os.path.join(ASSETS, "icon-512.png"))
    icon_1024.resize((256, 256), Image.LANCZOS).save(os.path.join(ASSETS, "icon-256.png"))

    ico_sizes = [16, 24, 32, 48, 64, 128, 256]
    frames = [icon_1024.resize((s, s), Image.LANCZOS) for s in ico_sizes]
    frames[-1].save(os.path.join(ASSETS, "antyam.ico"), format="ICO",
                    sizes=[(s, s) for s in ico_sizes], append_images=frames[:-1])

    icns_sizes = [16, 32, 64, 128, 256, 512, 1024]
    write_icns(os.path.join(ASSETS, "antyam.icns"),
               [icon_1024.resize((s, s), Image.LANCZOS) for s in icns_sizes])

    draw_banner(icon_1024)
    print("wrote Antyam icons + icns + social-preview.png")


if __name__ == "__main__":
    main()
