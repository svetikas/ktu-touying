#!/usr/bin/env python3
import re
import subprocess
import sys
import tempfile
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent

# (title slide, content slide) page numbers for each template
OLD_PAGES = (1, 4)
NEW_PAGES = (1, 5)

W = 1100            # slide cell width
H = round(W * 9 / 16)
M = 48              # outer margin
G = 48              # column gutter
LH = 64             # label bar height
LGAP = 12           # label -> first slide
RG = 36             # row gap
QUALITY = 88


def run(cmd: list[str]) -> None:
    _ = subprocess.run(cmd, check=True)

def pagenum(path: Path) -> int:
    return int(re.search(r"(\d+)\.png$", path.name).group(1))

def render_pages(typ_file: str, stem: str, wanted: tuple[int, int], work: Path) -> dict[int, Path]:
    pdf = work / f"{stem}.pdf"
    run(["typst", "compile", str(ROOT / typ_file), str(pdf)])
    out: dict[int, Path] = {}
    for p in wanted:
        run(["pdftoppm", "-png", "-r", "150", "-f", str(p), "-l", str(p),
             str(pdf), str(work / stem)])
        out[p] = max(work.glob(f"{stem}-*.png"), key=pagenum)
    return out


def label_font(size: float) -> ImageFont.ImageFont | ImageFont.FreeTypeFont:
    try:
        return ImageFont.truetype("LiberationSans-Bold.ttf", size)
    except OSError:
        return ImageFont.load_default(size)



def compose(old: dict[int, Path], new: dict[int, Path]) -> Image.Image:
    canvas = Image.new("RGB", (2 * M + 2 * W + G, M + LH + LGAP + H + RG + H + M), "white")
    d = ImageDraw.Draw(canvas)
    font = label_font(42)
    d.text((M, M), "Old template", font=font, fill="black")
    d.text((M + W + G, M), "New template", font=font, fill="black")

    def put(path: Path, x: int, y: int) -> None:
        im = Image.open(path).convert("RGB").resize((W, H), Image.LANCZOS)
        canvas.paste(im, (x, y))

    y0 = M + LH + LGAP
    put(old[OLD_PAGES[0]], M, y0)
    put(new[NEW_PAGES[0]], M + W + G, y0)
    put(old[OLD_PAGES[1]], M, y0 + H + RG)
    put(new[NEW_PAGES[1]], M + W + G, y0 + H + RG)
    return canvas


def main() -> None:
    try:
        with tempfile.TemporaryDirectory() as td:
            work = Path(td)
            old = render_pages("template/slides-old.typ", "old", OLD_PAGES, work)
            new = render_pages("template/slides.typ", "new", NEW_PAGES, work)
            canvas = compose(old, new)
    except FileNotFoundError as e:
        sys.exit(f"required program not found: {e.filename} (need typst, pdftoppm, Pillow)")
    except subprocess.CalledProcessError as e:
        sys.exit(f"command failed: {' '.join(map(str, e.cmd))}")

    out = ROOT / "preview.jpg"
    canvas.save(out, "JPEG", quality=QUALITY)
    print(f"wrote {out} ({canvas.width}x{canvas.height})")


if __name__ == "__main__":
    main()
