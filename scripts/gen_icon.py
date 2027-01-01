#!/usr/bin/env python3
"""Generate the Ghostty Blood brand assets.

Design: a deep-ink squircle plate with a soft arterial glow and a single glossy
blood-drop block cursor (tapered point, rounded base) with an ink cursor slot.
Writes:
  assets/icon-256.png, icon-512.png, icon-1024.png
  assets/ghostty.ico   (multi-size Windows icon, 16..256)
  assets/ghostty.icns  (macOS icon, PNG-based 16..1024)
  assets/social-preview.png (1280x640 GitHub banner)
"""
import io
import math
import os
import struct
from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ASSETS = os.path.join(ROOT, "assets")
S = 1024
INK_TOP = (30, 33, 42)
INK_BOTTOM = (9, 10, 13)
ARTERIAL_TOP = (244, 78, 82)
ARTERIAL_BOTTOM = (166, 16, 28)
SLOT = (12, 13, 17)
FONT_BOLD = "/usr/share/fonts/opentype/inter/Inter-Bold.otf"
FONT_MED = "/usr/share/fonts/opentype/inter/Inter-Medium.otf"
FONT_REG = "/usr/share/fonts/opentype/inter/Inter-Regular.otf"


def vertical_gradient(size, top, bottom):
    """Fast vertical gradient via a 1px-wide strip resized to `size`."""
    strip = Image.new("RGB", (1, size[1]))
    p = strip.load()
    for y in range(size[1]):
        t = y / max(1, size[1] - 1)
        p[0, y] = tuple(round(top[i] * (1 - t) + bottom[i] * t) for i in range(3))
    return strip.resize(size, Image.BILINEAR)


def rounded_mask(size, radius):
    m = Image.new("L", (size, size), 0)
    ImageDraw.Draw(m).rounded_rectangle([0, 0, size - 1, size - 1], radius=radius, fill=255)
    return m


def drop_polygon(cx, apex_y, cy, r, n=72):
    """Teardrop outline: apex + tangent lines + circular base."""
    d = cy - apex_y
    sin_t = r / d
    cos_t = math.sqrt(max(0.0, 1.0 - sin_t * sin_t))
    tangent_dx = r * cos_t
    tangent_y = cy - r * sin_t
    start = math.atan2(tangent_y - cy, tangent_dx)
    left_angle = math.atan2(tangent_y - cy, -tangent_dx)
    if left_angle < 0:
        left_angle += 2 * math.pi
    sweep_end = left_angle if left_angle > start else left_angle + 2 * math.pi
    pts = [(cx, apex_y)]
    for i in range(n + 1):
        a = start + (sweep_end - start) * (i / n)
        pts.append((cx + r * math.cos(a), cy + r * math.sin(a)))
    return pts


def draw_app_icon():
    canvas = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    plate_mask = rounded_mask(S, 228)
    plate = vertical_gradient((S, S), INK_TOP, INK_BOTTOM).convert("RGBA")
    glow = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    ImageDraw.Draw(glow).ellipse([230, 250, 794, 850], fill=(190, 30, 44, 90))
    glow = glow.filter(ImageFilter.GaussianBlur(120))
    plate = Image.alpha_composite(plate, Image.composite(glow, Image.new("RGBA", (S, S), (0, 0, 0, 0)), plate_mask))
    canvas.paste(plate, (0, 0), plate_mask)

    rim = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    rd = ImageDraw.Draw(rim)
    rd.rounded_rectangle([8, 8, S - 9, S - 9], radius=222, outline=(255, 255, 255, 46), width=8)
    rd.rounded_rectangle([18, 18, S - 19, S - 19], radius=212, outline=(0, 0, 0, 90), width=6)
    canvas = Image.alpha_composite(canvas, Image.composite(rim, Image.new("RGBA", (S, S), (0, 0, 0, 0)), plate_mask))

    pts = drop_polygon(cx=S / 2, apex_y=196, cy=585, r=252)
    drop_mask = Image.new("L", (S, S), 0)
    ImageDraw.Draw(drop_mask).polygon(pts, fill=255)

    shadow = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    shadow.paste((0, 0, 0, 120), (0, 24), drop_mask.filter(ImageFilter.GaussianBlur(26)))
    canvas = Image.alpha_composite(canvas, shadow)

    fill = vertical_gradient((S, S), ARTERIAL_TOP, ARTERIAL_BOTTOM).convert("RGBA")
    inner = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    ImageDraw.Draw(inner).ellipse([412, 380, 600, 470], fill=(255, 255, 255, 70))
    inner = inner.filter(ImageFilter.GaussianBlur(30))
    fill = Image.alpha_composite(fill, inner)
    canvas = Image.alpha_composite(canvas, Image.composite(fill, Image.new("RGBA", (S, S), (0, 0, 0, 0)), drop_mask))

    gloss = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    gdraw = ImageDraw.Draw(gloss)
    gdraw.ellipse([356, 326, 470, 392], fill=(255, 255, 255, 120))
    gdraw.ellipse([402, 566, 478, 660], fill=(255, 255, 255, 28))
    gloss = gloss.filter(ImageFilter.GaussianBlur(18))
    canvas = Image.alpha_composite(canvas, Image.composite(gloss, Image.new("RGBA", (S, S), (0, 0, 0, 0)), drop_mask))

    slot = Image.new("L", (S, S), 0)
    ImageDraw.Draw(slot).rounded_rectangle([380, 690, 644, 760], radius=34, fill=255)
    slot = slot.filter(ImageFilter.GaussianBlur(1.2))
    canvas = Image.alpha_composite(canvas, Image.composite(Image.new("RGBA", (S, S), SLOT + (255,)),
                                                           Image.new("RGBA", (S, S), (0, 0, 0, 0)), slot))
    lip = Image.new("RGBA", (S, S), (0, 0, 0, 0))
    ImageDraw.Draw(lip).rounded_rectangle([388, 764, 636, 770], radius=3, fill=(255, 255, 255, 36))
    canvas = Image.alpha_composite(canvas, Image.composite(lip, Image.new("RGBA", (S, S), (0, 0, 0, 0)), drop_mask))

    return canvas


def write_icns(path, sizes):
    # PNG-based ICNS chunks: icp4=16, icp5=32, icp6=64, ic07=128, ic08=256, ic09=512, ic10=1024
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
    bg = vertical_gradient((W, H), (20, 22, 29), (8, 9, 12)).convert("RGBA")
    glow = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    ImageDraw.Draw(glow).ellipse([760, 80, 1320, 640], fill=(190, 30, 44, 70))
    glow = glow.filter(ImageFilter.GaussianBlur(140))
    bg = Image.alpha_composite(bg, glow)

    icon = icon_1024.resize((300, 300), Image.LANCZOS)
    bg.alpha_composite(icon, (82, 170))

    try:
        f_title = ImageFont.truetype(FONT_BOLD, 104)
        f_sub = ImageFont.truetype(FONT_MED, 34)
        f_small = ImageFont.truetype(FONT_REG, 24)
    except OSError:
        f_title = f_sub = f_small = ImageFont.load_default()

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
    f_title = fitted("Ghostty Blood", FONT_BOLD, 104, max_text)
    f_sub = fitted("A Ghostty-compatible terminal for Windows, Linux & macOS.", FONT_MED, 34, max_text)
    f_small = fitted("Written in Blood  ·  1,340 themes  ·  tabs, splits & Quick Terminal", FONT_REG, 24, max_text)
    f_pill = ImageFont.truetype(FONT_REG, 24)

    d = ImageDraw.Draw(bg)
    d.text((x, 188), "Ghostty Blood", font=f_title, fill=(246, 247, 249, 255))
    d.text((x + 4, 322), "A Ghostty-compatible terminal for Windows, Linux & macOS.",
           font=f_sub, fill=(196, 201, 210, 255))
    d.text((x + 4, 374), "Written in Blood  ·  1,340 themes  ·  tabs, splits & Quick Terminal",
           font=f_small, fill=(150, 156, 168, 255))
    d.rounded_rectangle([x + 4, 432, x + 292, 486], radius=27, fill=(200, 32, 47, 235))
    d.text((x + 30, 444), "v0.1.0  ·  MIT", font=f_pill, fill=(255, 255, 255, 255))
    bg.convert("RGB").save(os.path.join(ASSETS, "social-preview.png"))


def main():
    os.makedirs(ASSETS, exist_ok=True)
    icon_1024 = draw_app_icon().resize((1024, 1024), Image.LANCZOS)
    icon_512 = icon_1024.resize((512, 512), Image.LANCZOS)
    icon_256 = icon_1024.resize((256, 256), Image.LANCZOS)
    icon_1024.save(os.path.join(ASSETS, "icon-1024.png"))
    icon_512.save(os.path.join(ASSETS, "icon-512.png"))
    icon_256.save(os.path.join(ASSETS, "icon-256.png"))

    ico_sizes = [16, 24, 32, 48, 64, 128, 256]
    frames = [icon_1024.resize((s, s), Image.LANCZOS) for s in ico_sizes]
    frames[-1].save(os.path.join(ASSETS, "ghostty.ico"), format="ICO",
                    sizes=[(s, s) for s in ico_sizes], append_images=frames[:-1])

    icns_sizes = [16, 32, 64, 128, 256, 512, 1024]
    write_icns(os.path.join(ASSETS, "ghostty.icns"),
               [icon_1024.resize((s, s), Image.LANCZOS) for s in icns_sizes])

    draw_banner(icon_1024)
    print("wrote icons + icns + social-preview.png")


if __name__ == "__main__":
    main()
