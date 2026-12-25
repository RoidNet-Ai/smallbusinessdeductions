#!/usr/bin/env python3
"""Compose the RoidNet store art from this app's own captured screens.

The pattern is the approved one: brand gradient with two soft glows, an
uppercase keyword pill, an ExtraBold headline with one accent word, a Bold
subline with air under it, and the app's own screen bleeding off the bottom.

    python3 store/art.py            # every locale, every size
    python3 store/art.py --only en  # one locale

Reads store/art_config.json and store/frames/<lang>/*.png, writes:
  fastlane/screenshots/<locale>/designed/               1320x2868
  fastlane/screenshots/<locale>/designed-1179x2556/     1179x2556
  fastlane/screenshots/<locale>/ipad13/                 2064x2752
  store/ios/header/header_<lang>.png                    3840x1646
  store/ios/search/search_<lang>.png                    3840x2560
  fastlane/metadata/android/<locale>/images/featureGraphic.png  1024x500
"""
import argparse
import json
import os
import sys

from PIL import Image, ImageDraw, ImageFilter, ImageFont

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import palette as P  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

def guard_output(path, planned, force, what):
    """Refuse to delete files this run would not write.

    These scripts empty a destination folder and then write their own set. On
    25 December travel.packinglist would have deleted four frames that ship and
    written two different ones in their place, and nothing about running it
    looked dangerous. So: name what this run writes, and stop if the folder
    holds anything else. --force is the only way past it.
    """
    if force or not os.path.isdir(path):
        return
    extra = sorted(set(os.listdir(path)) - set(planned))
    if extra:
        sys.exit(
            "refusing to run: %s (%s) holds %d file(s) this run would not "
            "write, and this script deletes before it writes:\n  %s\n"
            "Re-run with --force if deleting them is what you mean."
            % (path, what, len(extra), "\n  ".join(extra)))

FONT_DIR = os.path.join(ROOT, "assets", "fonts")
# Play's locale code for Arabic is "ar"; Apple's is "ar-SA". The two
# stores are fed from different folders, so the split is deliberate.
SHOT_DIR = {"en": "en-US", "ar": "ar-SA"}
PLAY_DIR = {"en": "en-US", "ar": "ar"}

# The four gates and the counts contract come from the shared kit; the
# composition below stays this app's own, because it is a different template.
sys.path.insert(0, os.environ.get(
    "STORE_SHEET_PATH",
    os.path.join(ROOT, "..", "roidnet-workflows", "store-sheet")))
from sheet import counts as C  # noqa: E402
from sheet import gates as G  # noqa: E402


# Play takes eight screenshots and Apple ten. The two dropped for Play are
# the frames whose message another frame already makes; the App Store set
# above is unchanged, so it still carries them.
PLAY_SKIP = ('05-mileage', '09-home-office')


_BRAND = None


def brand_colours():
    """The sheet's colours, from this app's own theme rather than the config.

    art_config.json keeps the copy; the colour comes from lib/core/app_config.dart
    so this sheet cannot wear another app's palette.
    """
    global _BRAND
    if _BRAND is None:
        _BRAND = P.brand('seed', 'accent')
    return _BRAND


def font(name, size):
    return ImageFont.truetype(os.path.join(FONT_DIR, name), size)


def hex_rgb(value):
    value = value.lstrip("#")
    return tuple(int(value[i:i + 2], 16) for i in (0, 2, 4))


def gradient(size, top, bottom):
    w, h = size
    top, bottom = hex_rgb(top), hex_rgb(bottom)
    img = Image.new("RGB", (1, h))
    px = img.load()
    for y in range(h):
        t = y / max(1, h - 1)
        px[0, y] = tuple(round(top[i] + (bottom[i] - top[i]) * t) for i in range(3))
    return img.resize(size, Image.BILINEAR)


def glow(img, cx, cy, radius, color, alpha):
    """A soft radial light, added with a screen-style blend so it reads as
    light on the gradient rather than a grey circle."""
    layer = Image.new("L", img.size, 0)
    draw = ImageDraw.Draw(layer)
    steps = 28
    for i in range(steps, 0, -1):
        r = radius * i / steps
        a = int(alpha * (1 - i / steps) ** 1.6)
        draw.ellipse([cx - r, cy - r, cx + r, cy + r], fill=a)
    layer = layer.filter(ImageFilter.GaussianBlur(radius * 0.12))
    rgb = img.convert("RGB")
    light = Image.new("RGB", rgb.size, hex_rgb(color))
    return Image.composite(Image.blend(rgb, light, 0.85), rgb, layer).convert(
        img.mode)


def text_width(draw, text, f, is_ar):
    if not text:
        return 0
    return draw.textlength(text, font=f, direction="rtl" if is_ar else "ltr",
                           language="ar" if is_ar else "en")


def wrap(draw, text, f, max_w, is_ar):
    """Wraps on words, keeping *accent* markers attached to their word."""
    words = []
    accent_open = False
    for chunk in text.split(" "):
        starts = chunk.startswith("*")
        ends = chunk.endswith("*") and len(chunk) > 1
        if starts:
            accent_open = True
        accent = accent_open
        words.append((chunk.strip("*"), accent))
        if ends:
            accent_open = False
    lines, current, width = [], [], 0
    space = text_width(draw, " ", f, is_ar)
    for word, accent in words:
        w = text_width(draw, word, f, is_ar)
        extra = w if not current else w + space
        if current and width + extra > max_w:
            lines.append(current)
            current, width = [(word, accent)], w
        else:
            current.append((word, accent))
            width += extra
    if current:
        lines.append(current)
    return lines


def draw_lines(draw, lines, f, cx, y, line_h, color, accent_color, is_ar):
    """Each line is laid out word by word so one word can carry the accent
    colour. Arabic words are placed right to left, in logical order."""
    direction = "rtl" if is_ar else "ltr"
    language = "ar" if is_ar else "en"
    space = draw.textlength(" ", font=f, direction=direction, language=language)
    for line in lines:
        order = list(reversed(line)) if is_ar else list(line)
        widths = [
            draw.textlength(word, font=f, direction=direction, language=language)
            for word, _ in order
        ]
        total = sum(widths) + space * (len(order) - 1)
        left = cx - total / 2
        for (word, accent), w in zip(order, widths):
            draw.text(
                (left, y),
                word,
                font=f,
                fill=accent_color if accent else color,
                anchor="la",
                direction=direction,
                language=language,
            )
            left += w + space
        y += line_h
    return y


def pill(img, draw, text, cx, y, f, color, is_ar, pad_x=34, pad_y=16, alpha=42):
    w = text_width(draw, text, f, is_ar)
    h = f.size + pad_y * 2
    box = [cx - w / 2 - pad_x, y, cx + w / 2 + pad_x, y + h]
    overlay = Image.new("RGBA", img.size, (0, 0, 0, 0))
    odraw = ImageDraw.Draw(overlay)
    odraw.rounded_rectangle(box, radius=h / 2, fill=(255, 255, 255, alpha),
                            outline=(255, 255, 255, 90), width=2)
    img.alpha_composite(overlay) if img.mode == "RGBA" else img.paste(
        Image.alpha_composite(img.convert("RGBA"), overlay).convert("RGB"), (0, 0))
    draw.text((cx, y + h / 2), text, font=f, fill=color, anchor="mm",
              direction="rtl" if is_ar else "ltr",
              language="ar" if is_ar else "en")
    return y + h


def trim_to_content(screen):
    """Crops the empty band under a screen whose content ends early.

    A capture is a full phone viewport; when the page under it is shorter than
    the viewport, the bottom is a flat strip of the page background. Inside a
    phone bezel that reads as an unfinished screen, so the frame carries only
    the part that has something in it.
    """
    w, h = screen.size
    px = screen.load()
    step = max(1, w // 48)
    columns = range(0, w, step)

    def signature(y):
        return tuple(px[x, y] for x in columns)

    bottom = signature(h - 1)
    last = h - 1
    floor = int(h * 0.45)
    while last > floor and signature(last) == bottom:
        last -= 1
    if last >= h - 2:
        return screen
    return screen.crop((0, 0, w, last + 1))


def phone(base, screen_path, left, top, width, bezel=16, radius=None):
    """The captured screen inside a phone bezel: the app's own pixels, trimmed
    to the content, bleeding off the bottom edge of the canvas."""
    screen = trim_to_content(Image.open(screen_path).convert("RGB"))
    inner_w = int(width - bezel * 2)
    inner_h = int(screen.height * inner_w / screen.width)
    screen = screen.resize((inner_w, inner_h), Image.LANCZOS)
    radius = radius if radius is not None else int(width * 0.095)
    body = Image.new("RGBA", (int(width), int(inner_h + bezel * 2)), (0, 0, 0, 0))
    bdraw = ImageDraw.Draw(body)
    bdraw.rounded_rectangle(
        [0, 0, body.width - 1, body.height - 1],
        radius=radius,
        fill=(255, 255, 255, 255),
    )
    bdraw.rounded_rectangle(
        [bezel, bezel, bezel + inner_w - 1, bezel + inner_h - 1],
        radius=int(radius * 0.86),
        fill=(12, 12, 14, 255),
    )
    mask = Image.new("L", (inner_w, inner_h), 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        [0, 0, inner_w - 1, inner_h - 1], radius=int(radius * 0.86), fill=255)
    body.paste(screen, (bezel, bezel), mask)
    # Dynamic island: the one detail that says "phone" at a glance.
    island_w, island_h = int(width * 0.24), int(width * 0.055)
    ImageDraw.Draw(body).rounded_rectangle(
        [(body.width - island_w) / 2, bezel + island_h * 0.45,
         (body.width + island_w) / 2, bezel + island_h * 1.45],
        radius=island_h / 2,
        fill=(8, 8, 10, 255),
    )
    shadow = Image.new("RGBA", base.size, (0, 0, 0, 0))
    sdraw = ImageDraw.Draw(shadow)
    sdraw.rounded_rectangle(
        [left + 6, top + 26, left + body.width + 6, top + body.height + 26],
        radius=radius,
        fill=(0, 0, 0, 110),
    )
    shadow = shadow.filter(ImageFilter.GaussianBlur(38))
    base.alpha_composite(shadow)
    base.alpha_composite(body, (int(left), int(top)))


def tablet(base, screen_path, left, top, width, bezel=22):
    """The iPad screen in a tablet body: a thin even bezel, no island, and the
    screen bleeding off the bottom like the phone frames.

    The capture under it is the app's own tablet layout (store/frames-ipad),
    held at a readable column on a 1032-point viewport, not a phone screen
    stretched to fit.
    """
    screen = trim_to_content(Image.open(screen_path).convert("RGB"))
    inner_w = int(width - bezel * 2)
    inner_h = int(screen.height * inner_w / screen.width)
    screen = screen.resize((inner_w, inner_h), Image.LANCZOS)
    radius = int(width * 0.030)
    body = Image.new("RGBA", (int(width), int(inner_h + bezel * 2)), (0, 0, 0, 0))
    bdraw = ImageDraw.Draw(body)
    bdraw.rounded_rectangle([0, 0, body.width - 1, body.height - 1],
                            radius=radius, fill=(255, 255, 255, 255))
    bdraw.rounded_rectangle([bezel, bezel, bezel + inner_w - 1, bezel + inner_h - 1],
                            radius=int(radius * 0.7), fill=(12, 12, 14, 255))
    mask = Image.new("L", (inner_w, inner_h), 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        [0, 0, inner_w - 1, inner_h - 1], radius=int(radius * 0.7), fill=255)
    body.paste(screen, (bezel, bezel), mask)
    shadow = Image.new("RGBA", base.size, (0, 0, 0, 0))
    sdraw = ImageDraw.Draw(shadow)
    sdraw.rounded_rectangle(
        [left + 8, top + 30, left + body.width + 8, top + body.height + 30],
        radius=radius, fill=(0, 0, 0, 110))
    shadow = shadow.filter(ImageFilter.GaussianBlur(40))
    base.alpha_composite(shadow)
    base.alpha_composite(body, (int(left), int(top)))



# Counts come from store/counts.json, which the app's own test writes from the
# content. This file used to count the content itself, in parallel with the
# test, and the two had already drifted: it found 12 guides where the app holds
# 22, because it read two of the four guide files. A second opinion that is
# wrong is worse than no second opinion, so the file the test writes is the
# source and there is nothing here to drift from it.
COUNTS = {}


def load_counts():
    COUNTS.update(C.load(ROOT))
    return COUNTS


def fill(text):
    return C.fill(text, COUNTS)


def compose(size, cfg, screen_path, lang, headline, subline, title=None,
            keyword=None, device="phone"):
    headline = fill(headline)
    subline = fill(subline)
    is_ar = lang == "ar"
    brand = brand_colours()
    img = gradient(size, brand["top"], brand["bottom"]).convert("RGBA")
    w, h = size
    img = glow(img, w * 0.86, h * 0.06, w * 0.55, brand["glow"], 70)
    img = glow(img, w * 0.08, h * 0.46, w * 0.5, brand["glow"], 46)
    draw = ImageDraw.Draw(img)

    # Uppercase keyword pill in the accent colour, one per frame, above the
    # headline. It is what makes the ten listings read as one family.
    y = int(h * 0.040)
    if keyword:
        kw_font = font("Almarai-ExtraBold.ttf", int(w * 0.0408))
        y = pill(img, draw, keyword, w / 2, y, kw_font,
                 hex_rgb(brand["accent"]), is_ar)
        y += int(h * 0.016)
    else:
        y = int(h * 0.052)

    head_font = font("Almarai-ExtraBold.ttf", int(w * 0.079))
    lines = wrap(draw, headline, head_font, int(w * 0.88), is_ar)
    y += int(h * 0.016)
    y = draw_lines(draw, lines, head_font, w / 2, y, int(head_font.size * 1.16),
                   (255, 255, 255), hex_rgb(brand["accent"]), is_ar)

    sub_font = font("Almarai-Bold.ttf", int(w * 0.034))
    sub_lines = wrap(draw, subline, sub_font, int(w * 0.84), is_ar)
    y += int(h * 0.022)
    y = draw_lines(draw, sub_lines, sub_font, w / 2, y, int(sub_font.size * 1.34),
                   (255, 255, 255), hex_rgb(brand["accent"]), is_ar)

    if title:
        # Header/search art: the phone sits on the right, text on the left.
        pass
    if device == "tablet":
        device_w = int(w * 0.88)
        top = max(y + int(h * 0.030), int(h * 0.24))
        tablet(img, screen_path, (w - device_w) / 2, top, device_w)
    else:
        phone_w = int(w * 0.80)
        top = max(y + int(h * 0.035), int(h * 0.30))
        phone(img, screen_path, (w - phone_w) / 2, top, phone_w)
    return img.convert("RGB")


def compose_wide(size, cfg, screen_path, lang, title, subline, phone_side):
    """The App Store header and search art: text in one column, the app's own
    screen in the other, and neither ever crosses into the other.

    Both strings go through fill(): this art is rendered from the same config
    as the frames, and a {placeholder} that was never filled is what once put
    a literal "{deductions}" into the header.
    """
    title = fill(title)
    subline = fill(subline)
    is_ar = lang == "ar"
    brand = brand_colours()
    img = gradient(size, brand["top"], brand["bottom"]).convert("RGBA")
    w, h = size
    img = glow(img, w * 0.75, h * 0.08, w * 0.5, brand["glow"], 64)
    img = glow(img, w * 0.10, h * 0.90, w * 0.4, brand["glow"], 38)
    draw = ImageDraw.Draw(img)

    # Two columns with a hard boundary: 5% margin, then the text column, then
    # the phone's column. The old version centred the text on a fraction of the
    # canvas and dropped the phone on top of it, which is how a word ended up
    # under the bezel and clipped at the edge.
    if is_ar:
        text_left, text_right = w * 0.50, w * 0.95
    else:
        text_left, text_right = w * 0.05, w * 0.50
    text_w = text_right - text_left
    text_cx = (text_left + text_right) / 2

    head_font = font("Almarai-ExtraBold.ttf", int(h * 0.150))
    lines = wrap(draw, title, head_font, int(text_w), is_ar)
    sub_font = font("Almarai-Bold.ttf", int(h * 0.058))
    sub_lines = wrap(draw, subline, sub_font, int(text_w), is_ar)
    line_h = int(head_font.size * 1.14)
    sub_h = int(sub_font.size * 1.32)
    block = len(lines) * line_h + int(h * 0.045) + len(sub_lines) * sub_h
    y = (h - block) / 2
    y = draw_lines(draw, lines, head_font, text_cx, y, line_h,
                   (255, 255, 255), hex_rgb(brand["accent"]), is_ar)
    y += int(h * 0.045)
    draw_lines(draw, sub_lines, sub_font, text_cx, y, sub_h,
               (255, 255, 255), hex_rgb(brand["accent"]), is_ar)

    phone_w = int(min(w * 0.40, h * 0.95))
    left = w * 0.05 if is_ar else w - w * 0.05 - phone_w
    phone(img, screen_path, left, int(h * 0.10), phone_w)
    return img.convert("RGB")


def compose_feature(size, cfg, lang, headline, subline):
    headline = fill(headline)
    subline = fill(subline)
    is_ar = lang == "ar"
    brand = brand_colours()
    img = gradient(size, brand["top"], brand["bottom"]).convert("RGBA")
    w, h = size
    img = glow(img, w * 0.9, h * 0.1, w * 0.5, brand["glow"], 60)
    draw = ImageDraw.Draw(img)
    head_font = font("Almarai-ExtraBold.ttf", int(h * 0.155))
    lines = wrap(draw, headline, head_font, int(w * 0.86), is_ar)
    y = int(h * 0.24)
    y = draw_lines(draw, lines, head_font, w / 2, y, int(head_font.size * 1.14),
                   (255, 255, 255), hex_rgb(brand["accent"]), is_ar)
    sub_font = font("Almarai-Bold.ttf", int(h * 0.068))
    sub_lines = wrap(draw, subline, sub_font, int(w * 0.84), is_ar)
    draw_lines(draw, sub_lines, sub_font, w / 2, y + int(h * 0.03),
               int(sub_font.size * 1.3), (255, 255, 255),
               hex_rgb(brand["accent"]), is_ar)
    return img.convert("RGB")


def main():
    load_counts()
    parser = argparse.ArgumentParser()
    parser.add_argument("--only", default=None, help="en or ar")
    parser.add_argument("--force", action="store_true",
                        help="delete shipping files this run would not write")
    args = parser.parse_args()

    with open(os.path.join(ROOT, "store", "art_config.json")) as fh:
        cfg = json.load(fh)

    # The four gates, before a single pixel is drawn.
    frames = cfg["frames"]
    # The capture set this compositor reads: every frame in the config, in both
    # languages the app ships. Named and counted, so a language that lost its
    # captures fails saying which file is gone rather than drawing a blank frame.
    owed = len(frames) * len(("en", "ar"))
    missing = [f"{lang}/{frame['file']}.png" for frame in frames
               for lang in ("en", "ar")
               if not os.path.exists(os.path.join(ROOT, "store", "frames", lang,
                                                  f"{frame['file']}.png"))]
    if missing:
        sys.exit("capture set shrank: %d of %d captures missing from store/frames: %s"
                 % (len(missing), owed, ", ".join(missing[:8])))

    # The reverse check, which the existence test above cannot make: a capture
    # that no test writes is a picture from a walk that no longer exists. It
    # passes any existence check and ships a frame the app cannot produce - four
    # of this repo's ten were exactly that. store/captures.json is the manifest
    # of what the capture test writes; both the compositor's request and the
    # tree have to agree with it.
    with open(os.path.join(ROOT, "store", "captures.json")) as fh:
        manifest = {(n[:-4] if n.endswith(".png") else n) for n in json.load(fh)}
    unrequested = [frame["file"] for frame in frames if frame["file"] not in manifest]
    if unrequested:
        sys.exit("compositor asks for frames no capture writes: %s"
                 % ", ".join(unrequested))
    orphans = []
    for lang in ("en", "ar"):
        d = os.path.join(ROOT, "store", "frames", lang)
        if not os.path.isdir(d):
            continue
        for f in sorted(os.listdir(d)):
            if f.endswith(".png") and f[:-4] not in manifest:
                orphans.append(f"{lang}/{f}")
    if orphans:
        sys.exit("captures no test writes: %s" % ", ".join(orphans[:10]))
    G.store_limits(frames)
    G.captures_are_showable(ROOT, [f"{frame['file']}.png" for frame in frames])
    for gate_lang in ("en", "ar"):
        G.prices_are_traceable(ROOT, [
            {"pill": frame[gate_lang].get("keyword", ""),
             "sub": frame[gate_lang].get("subline", ""),
             "lines": [[(frame[gate_lang].get("headline", ""), False)]]}
            for frame in frames])

    langs = [args.only] if args.only else ["en", "ar"]
    for lang in langs:
        locale = SHOT_DIR[lang]
        play_locale = PLAY_DIR[lang]
        frames_dir = os.path.join(ROOT, "store", "frames", lang)
        out_phone = os.path.join(ROOT, "fastlane", "screenshots", locale, "designed")
        out_1179 = os.path.join(ROOT, "fastlane", "screenshots", locale,
                                "designed-1179x2556")
        out_ipad = os.path.join(ROOT, "fastlane", "screenshots", locale, "ipad13")
        designed = {f"{i:02d}.png" for i in range(1, len(cfg["frames"]) + 1)}
        for d in (out_phone, out_1179, out_ipad):
            os.makedirs(d, exist_ok=True)
            guard_output(d, designed, args.force, "designed frames")
            for old in os.listdir(d):
                os.remove(os.path.join(d, old))

        for index, frame in enumerate(cfg["frames"], start=1):
            screen = os.path.join(frames_dir, f"{frame['file']}.png")
            if not os.path.exists(screen):
                sys.exit(f"missing capture: {screen}")
            copy = frame[lang]
            name = f"{index:02d}.png"
            compose((1320, 2868), cfg, screen, lang, copy["headline"],
                    copy["subline"], keyword=copy.get("keyword")).save(os.path.join(out_phone, name))
            compose((1179, 2556), cfg, screen, lang, copy["headline"],
                    copy["subline"], keyword=copy.get("keyword")).save(os.path.join(out_1179, name))
            ipad_screen = os.path.join(ROOT, "store", "frames-ipad", lang,
                                       f"{frame['file']}.png")
            if not os.path.exists(ipad_screen):
                sys.exit(f"missing tablet capture: {ipad_screen}")
            ipad = compose((2064, 2752), cfg, ipad_screen, lang,
                           copy["headline"], copy["subline"],
                           keyword=copy.get("keyword"), device="tablet")
            ipad.save(os.path.join(out_ipad, name))
            print("frame", locale, name, copy["headline"].replace("*", ""))

        header_dir = os.path.join(ROOT, "store", "ios", "header")
        search_dir = os.path.join(ROOT, "store", "ios", "search")
        os.makedirs(header_dir, exist_ok=True)
        os.makedirs(search_dir, exist_ok=True)
        hero = os.path.join(frames_dir, f"{cfg['frames'][0]['file']}.png")
        compose_wide((3840, 1646), cfg, hero, lang, cfg["header"][lang]["title"],
                     cfg["header"][lang]["subline"], "right").save(
            os.path.join(header_dir, f"header_{lang}.png"))
        compose_wide((3840, 2560), cfg, hero, lang, cfg["search"][lang]["title"],
                     cfg["search"][lang]["subline"], "right").save(
            os.path.join(search_dir, f"search_{lang}.png"))
        # Play rejects anything longer than 2:1, and the designed frame is
        # 2.17:1, so each one is set on a brand canvas at 1080x1920.
        play_dir = os.path.join(ROOT, "fastlane", "metadata", "android",
                                play_locale, "images", "phoneScreenshots")
        os.makedirs(play_dir, exist_ok=True)
        published = [(i, f) for i, f in enumerate(cfg["frames"], start=1)
                     if f["file"] not in PLAY_SKIP]
        guard_output(play_dir, {f"{i:02d}.png" for i in range(1, len(published) + 1)},
                     args.force, "Play phone screenshots")
        for old in os.listdir(play_dir):
            os.remove(os.path.join(play_dir, old))
        for play_index, (index, _frame) in enumerate(published, start=1):
            shot = Image.open(os.path.join(out_phone, f"{index:02d}.png"))
            canvas = gradient((1080, 1920), cfg["brand"]["top"],
                              cfg["brand"]["bottom"])
            scaled = shot.resize((int(shot.width * 1920 / shot.height), 1920),
                                 Image.LANCZOS)
            canvas.paste(scaled, ((1080 - scaled.width) // 2, 0))
            canvas.save(os.path.join(play_dir, f"{play_index:02d}.png"))
        feature_dir = os.path.join(ROOT, "fastlane", "metadata", "android",
                                   play_locale, "images")
        os.makedirs(feature_dir, exist_ok=True)
        compose_feature((1024, 500), cfg, lang, cfg["feature"][lang]["headline"],
                        cfg["feature"][lang]["subline"]).save(
            os.path.join(feature_dir, "featureGraphic.png"))
        print("wide art", lang)
    G.seeded_notice(ROOT)


if __name__ == "__main__":
    main()
