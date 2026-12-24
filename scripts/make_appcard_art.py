"""Render DriveDeck app-card artwork from the project-owned vehicle image."""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter, ImageFont, ImageOps

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "appcard"
SRC = ROOT / "app" / "assets" / "unyx07-side.png"

def font(size, bold=False):
    name = "msyhbd.ttc" if bold else "msyh.ttc"
    for candidate in (Path("C:/Windows/Fonts") / name, Path("C:/Windows/Fonts/segoeuib.ttf")):
        if candidate.exists():
            return ImageFont.truetype(str(candidate), size)
    return ImageFont.load_default()

def gradient(size, top, bottom):
    w, h = size
    out = Image.new("RGB", size)
    draw = ImageDraw.Draw(out)
    for y in range(h):
        t = y / max(1, h - 1)
        draw.line((0, y, w, y), fill=tuple(round(top[i] * (1 - t) + bottom[i] * t) for i in range(3)))
    return out

def cover_image():
    w, h = 976, 596
    base = gradient((w, h), (3, 22, 16), (2, 10, 8))
    car = Image.open(SRC).convert("RGB")
    car = ImageOps.fit(car, (976, 466), method=Image.Resampling.LANCZOS, centering=(0.5, 0.5))
    base.paste(car, (0, 130))
    # Darken the top so the MAML title stays legible over the sky.
    shade = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    sd = ImageDraw.Draw(shade)
    for y in range(0, 245):
        a = round(205 * (1 - y / 245) ** 1.35)
        sd.line((0, y, w, y), fill=(3, 14, 10, a))
    for y in range(420, h):
        a = round(175 * ((y - 420) / (h - 420)) ** 1.2)
        sd.line((0, y, w, y), fill=(2, 10, 8, a))
    out = Image.alpha_composite(base.convert("RGBA"), shade)
    return out.convert("RGB")

def draw_cover_preview(base):
    img = base.copy()
    d = ImageDraw.Draw(img, "RGBA")
    d.text((342, 46), "背屏直达", font=font(20, True), fill=(104, 225, 197, 255))
    d.text((338, 78), "驭屏车控", font=font(62, True), fill=(241, 247, 246, 255))
    d.text((342, 158), "连接官方车控 · 一触即达", font=font(24), fill=(190, 212, 207, 255))
    d.rounded_rectangle((566, 478, 908, 560), radius=41, fill=(104, 225, 197, 255))
    d.text((642, 493), "进入车控  ›", font=font(29, True), fill=(7, 20, 16, 255))
    return img

def icon_image():
    s = 256
    img = gradient((s, s), (14, 43, 35), (4, 15, 12)).convert("RGBA")
    d = ImageDraw.Draw(img, "RGBA")
    # Subtle halo and rim, then the compact DriveDeck D mark.
    for r, a in ((104, 20), (92, 32), (80, 24)):
        d.ellipse((s//2-r, s//2-r, s//2+r, s//2+r), outline=(104, 225, 197, a), width=4)
    d.rounded_rectangle((48, 48, 208, 208), radius=54, outline=(104, 225, 197, 210), width=5)
    f = font(138, True)
    box = d.textbbox((0, 0), "D", font=f)
    d.text(((s - (box[2]-box[0]))//2 - box[0], (s - (box[3]-box[1]))//2 - box[1] - 4), "D", font=f, fill=(244, 250, 248, 255))
    return img.resize((192, 192), Image.Resampling.LANCZOS)

def main():
    for folder in ("assets", "app", "preview"):
        (OUT / folder).mkdir(parents=True, exist_ok=True)
    base = cover_image()
    base.save(OUT / "assets" / "card_bg.jpg", quality=93, optimize=True)
    icon = icon_image()
    icon.save(OUT / "app" / "app_icon.png", optimize=True)
    icon.save(OUT / "app" / "app_icon_dark.png", optimize=True)
    icon.save(OUT / "assets" / "app_icon.png", optimize=True)
    preview = draw_cover_preview(base).resize((480, 293), Image.Resampling.LANCZOS)
    preview.save(OUT / "preview" / "preview_rearscreen_popsicle_0.jpg", quality=92, optimize=True)
    preview.save(OUT / "preview" / "preview_rearscreen_popsicle_dark_0.jpg", quality=92, optimize=True)
    print("Generated DriveDeck app-card artwork")

if __name__ == "__main__":
    main()
