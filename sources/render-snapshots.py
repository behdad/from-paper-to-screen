#!/usr/bin/env python3
"""Render unaltered rectangular excerpts of the cited proposal PDF pages.

Clip coordinates are in PDF points from the upper-left corner. Render at
216 dpi for context views and 432 dpi for focused projection details.
"""

from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
import shutil

from PIL import Image, ImageChops

ROOT = Path(__file__).resolve().parent.parent
SNAPSHOTS = [
    # name, source, PDF page (1-based), x, y, width, height
    ("rohingya-handwriting", "hanifi-rohingya-L2-15-278.pdf", 27, 126, 140, 350, 450),
    ("rohingya-chart", "hanifi-rohingya-L2-15-278.pdf", 12, 225, 65, 150, 264),
    ("rohingya-properties", "hanifi-rohingya-L2-15-278.pdf", 8, 70, 610, 430, 112),
    ("kawi-manuscript", "kawi-L2-20-284R.pdf", 24, 84, 277, 426, 158),
    ("kawi-attestations", "kawi-L2-20-284R.pdf", 41, 71, 65, 454, 258),
    ("rupee-heading", "indian-rupee-L2-10-249R.pdf", 1, 40, 178, 510, 28),
    ("rupee-design", "indian-rupee-L2-10-249R.pdf", 1, 140, 361, 300, 202),
    ("reiwa-heading", "reiwa-L2-19-094.pdf", 1, 202, 95, 313, 65),
    ("reiwa-character", "reiwa-L2-19-094.pdf", 1, 104, 341, 220, 36),
]

for name, source, page, x, y, width, height in SNAPSHOTS:
    subprocess.run([
        "pdftoppm", "-f", str(page), "-l", str(page), "-r", "216",
        "-x", str(x * 3), "-y", str(y * 3),
        "-W", str(width * 3), "-H", str(height * 3),
        "-png", "-singlefile", str(ROOT / "sources" / source),
        str(ROOT / "assets" / name),
    ], check=True)

# Focused proposal evidence for projection. These are rectangular excerpts,
# rendered at 432 dpi; source scans are not sharpened or reconstructed.
DETAIL_SNAPSHOTS = [
    ("rohingya-primer-detail", "hanifi-rohingya-L2-15-278.pdf", 27, 126, 140, 350, 340),
    ("rohingya-first-cell", "hanifi-rohingya-L2-15-278.pdf", 12, 225, 65, 50, 63),
    ("kawi-ka-row", "kawi-L2-20-284R.pdf", 41, 71, 95, 413, 55),
    ("reiwa-date", "reiwa-L2-19-094.pdf", 1, 443, 141, 70, 17),
    ("reiwa-name", "reiwa-L2-19-094.pdf", 1, 106, 341, 196, 18),
]
for name, source, page, x, y, width, height in DETAIL_SNAPSHOTS:
    subprocess.run([
        "pdftoppm", "-f", str(page), "-l", str(page), "-r", "432",
        "-x", str(x * 6), "-y", str(y * 6),
        "-W", str(width * 6), "-H", str(height * 6),
        "-png", "-singlefile", str(ROOT / "sources" / source),
        str(ROOT / "assets" / name),
    ], check=True)

# Preserve the native 600 dpi, 1-bit typeset examples, rather than rendering
# the whole page down to 216 dpi. The editor screenshot (image 000) is only a
# 600 x 349 JPEG in the source PDF; keep its PNG extraction for reference,
# but use the much sharper mathematics example on the FarsiTeX slide.
with TemporaryDirectory(prefix="farsitex-images-") as temp:
    prefix = str(Path(temp) / "image")
    subprocess.run([
        "pdfimages", "-png",
        str(ROOT / "sources/archive-review/farsitex-paper.pdf"), prefix,
    ], check=True)
    for number, name in [
        (0, "farsitex-editor"),
        (1, "farsitex-mathematics"),
        (2, "farsitex-hafez"),
    ]:
        shutil.copyfile(
            f"{prefix}-{number:03d}.png", ROOT / "assets" / f"{name}.png",
        )
    # Remove only the poem image's empty outer border, retaining all ink and
    # 20 native pixels of padding. Preserve its pixels without resampling.
    path = ROOT / "assets/farsitex-hafez.png"
    with Image.open(path) as image:
        left, top, right, bottom = ImageChops.invert(image.convert("L")).getbbox()
        image.crop((
            max(0, left - 20), max(0, top - 20),
            min(image.width, right + 20), min(image.height, bottom + 20),
        )).save(path)

# Native-pixel details of the historical pages. These are rectangular crops
# only: no retouching, resizing, sharpening, or reconstructed letterforms.
# Bounds are (left, top, right, bottom) in the original downloaded images.
PAGE_DETAILS = [
    ("gutenberg-type-detail", "gutenberg-bible.jpg", (385, 1316, 1620, 1940)),
    ("hafez-calligraphy-detail", "divan-of-hafez.jpg", (160, 1418, 1115, 1896)),
    ("hafez-poem-manuscript", "divan-of-hafez.jpg", (160, 1418, 1115, 2420)),
]

for name, original, bounds in PAGE_DETAILS:
    with Image.open(ROOT / "assets" / original) as image:
        image.crop(bounds).save(ROOT / "assets" / f"{name}.png")

# Small full-page context views accompany the native-resolution details.
for name, original in [
    ("gutenberg-page", "gutenberg-bible.jpg"),
    ("hafez-page", "divan-of-hafez.jpg"),
]:
    with Image.open(ROOT / "assets" / original) as image:
        image.thumbnail((500, 500), Image.Resampling.LANCZOS)
        image.save(ROOT / "assets" / f"{name}.png")

# User-supplied childhood photographs. Originals stay local; the high-quality
# JPEG presentation copies are tracked to keep the PDF and repository small.
for name, limit in [
    ("childhood-seaside", 1920),
    ("childhood-red-suit", 1600),
    ("childhood-family", 1024),
    ("childhood-sand", 1024),
    ("programming-competitions", 1024),
]:
    with Image.open(ROOT / "sources" / "childhood-originals" / (name + ".png")) as original:
        photo = original.convert("RGB")
        photo.thumbnail((limit, limit), Image.Resampling.LANCZOS)
        photo.save(ROOT / "assets" / (name + ".jpg"), quality=95, subsampling=0, optimize=True)

# Native portrait crops from the credited State of Text Rendering 2024 montage.
with Image.open(ROOT / "assets" / "text2024-maintainers.png") as montage:
    for name, bounds in [
        ("khaled-hosny", (2, 74, 317, 389)),
        ("werner-lemberg", (518, 74, 833, 389)),
        ("cosimo-lupo", (1062, 74, 1377, 389)),
    ]:
        montage.crop(bounds).save(ROOT / "assets" / (name + ".png"))

# User-supplied museum photograph illustrating the print-shop milestone.
with Image.open(ROOT / "sources/photo-originals/heidelberg-press.png") as original:
    photo = original.convert("RGB")
    photo.thumbnail((1600, 1600), Image.Resampling.LANCZOS)
    photo.save(ROOT / "assets/heidelberg-press.jpg", quality=95, subsampling=0, optimize=True)

# Bibby mascots: preserve the paths in Knuth’s downloadable EPS originals.
import gzip
import urllib.request
for name in ("tex", "meta"):
    eps = ROOT / "sources" / (name + "-bibby.eps")
    pdf = ROOT / "sources" / (name + "-bibby.pdf")
    if not eps.exists():
        eps.write_bytes(gzip.decompress(urllib.request.urlopen(
            "https://www-cs.stanford.edu/~knuth/" + name + ".eps.gz").read()))
    data = eps.read_text()
    if not data.startswith("%!PS-Adobe"):
        eps.write_text("%!PS-Adobe-3.0 EPSF-3.0\n%" + data[2:])
    subprocess.run(["gs", "-q", "-dSAFER", "-dBATCH", "-dNOPAUSE", "-dEPSCrop",
        "-sDEVICE=pdfwrite", "-sOutputFile=" + str(pdf), str(eps)], check=True)
    subprocess.run(["pdftocairo", "-svg", str(pdf),
        str(ROOT / "assets" / (name + "-bibby.svg"))], check=True)
