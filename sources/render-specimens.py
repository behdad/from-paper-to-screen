#!/usr/bin/env python3
"""Render the lecture's actual font specimens with HarfBuzz.

The generated SVGs are committed build inputs; normal `make` needs only Typst.
Pass other font/tool paths to regenerate the specimens on another machine.
"""

import argparse
import json
from pathlib import Path
import subprocess
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parent.parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--hb-view", default="/home/behdad/harfbuzz/build/util/hb-view")
parser.add_argument("--variable-font", default="/home/behdad/.fonts/out.ttf")
parser.add_argument("--color-font", default="/home/behdad/color-fonts/fonts/noto-glyf_colr_1.ttf")
parser.add_argument("--indic-font", default="/usr/share/fonts/google-noto/NotoSansDevanagari-Regular.ttf")
parser.add_argument("--arabic-font", default="/usr/share/fonts/google-noto/NotoNaskhArabic-Regular.ttf")
args = parser.parse_args()

for weight in (200, 500, 850):
    for width in (25, 100, 151):
        output = ROOT / "assets" / f"vf-w{weight}-d{width}.svg"
        subprocess.run([
            args.hb_view, args.variable_font, "HarfBuzz",
            "--font-size=100", "--font-extents=100,-30,0", "--margin=8",
            "--background=none", "--foreground=333333",
            f"--variations=wght={weight},wdth={width}",
            "--output-format=svg", f"--output-file={output}",
        ], check=True)

subprocess.run([
    args.hb_view, args.color_font, "🦋👩‍❤️‍👨🌈", "--font-size=180",
    "--background=none", "--paint", "--margin=8",
    "--output-format=svg", f"--output-file={ROOT / 'assets/color-emoji.svg'}",
], check=True)

# Inline color emoji for the closing journey.
for name, value in (("butterfly", "🦋"), ("rainbow", "🌈")):
    subprocess.run([
        args.hb_view, args.color_font, value, "--font-size=100",
        "--background=none", "--paint", "--ink", "--margin=0",
        "--output-format=svg", f"--output-file={ROOT / 'assets' / ('emoji-' + name + '.svg')}",
    ], check=True)

# The rainbow palette is assigned in output-glyph order. For this word,
# I precedes HA, NA+VIRAMA form one half-form, then DA and II follow.
subprocess.run([
    args.hb_view, args.indic_font, "हिन्दी", "--font-size=180", "--ink",
    "--background=none", "--rainbow", "--stroke=", "--margin=10",
    "--output-format=svg", f"--output-file={ROOT / 'assets/indic-hindi.svg'}",
], check=True)

for name, value, color in (
    ("ha", "ह", "FF6200BB"),
    ("i", "◌ि", "DA0000BB"),
    ("na", "न", "D4B900BB"),
    ("virama", "◌्", "D4B900BB"),
    ("da", "द", "005100BB"),
    ("ii", "◌ी", "000CFFBB"),
):
    subprocess.run([
        args.hb_view, args.indic_font, value, "--font-size=100", "--ink",
        "--background=none", f"--foreground={color}", "--stroke=", "--margin=10",
        "--output-format=svg", f"--output-file={ROOT / 'assets' / ('indic-input-' + name + '.svg')}",
    ], check=True)

for name, value, features in (
    ("arabic-joined", "كتب", None),
    ("arabic-unjoined", "كتب", "init=0,medi=0,fina=0,rlig=0"),
    ("arabic-marks", "كَتَبَ", None),
):
    command = [
        args.hb_view, args.arabic_font, value, "--font-size=150",
        "--font-extents=170,-90,0", "--margin=8", "--direction=rtl",
        "--script=arab", "--language=ar",
        "--background=none", "--foreground=333333", "--output-format=svg",
        f"--output-file={ROOT / 'assets' / (name + '.svg')}",
    ]
    if features:
        command.append(f"--features={features}")
    subprocess.run(command, check=True)

# Reconstruct the historical missing medial substitution for Persian yeh.
# Join controls isolate only the yeh while retaining the neighbouring forms.
# Both words have the same font size and vertical metrics, not equal widths.
for name, value in (
    ("persian-rainbow-correct", "رنگین\u200cکمان"),
    ("persian-rainbow-broken", "رنگ\u200d\u200cی\u200c\u200dن\u200cکمان"),
):
    subprocess.run([
        args.hb_view, args.arabic_font, value, "--font-size=170",
        "--font-extents=190,-100,0", "--margin=8", "--direction=rtl",
        "--script=arab", "--language=fa", "--background=none",
        "--foreground=333333", "--output-format=svg",
        f"--output-file={ROOT / 'assets' / (name + '.svg')}",
    ], check=True)
    # Color the source yeh cluster, including its dots, rather than guessing
    # SVG glyph IDs. hb-view emits one use element per shaped glyph.
    shaped = json.loads(subprocess.check_output([
        str(Path(args.hb_view).with_name("hb-shape")), args.arabic_font, value,
        "--language=fa", "--output-format=json",
    ], text=True))
    path = ROOT / "assets" / (name + ".svg")
    ET.register_namespace("", "http://www.w3.org/2000/svg")
    ET.register_namespace("xlink", "http://www.w3.org/1999/xlink")
    tree = ET.parse(path)
    uses = tree.getroot().findall(".//{http://www.w3.org/2000/svg}use")
    assert len(uses) == len(shaped), name
    for use, glyph in zip(uses, shaped):
        if glyph["cl"] == value.index("ی"):
            use.set("fill", "#C84E4E")
    tree.write(path, encoding="unicode", xml_declaration=True)

print("Rendered variable, color, Indic, Arabic, and Persian font specimens.")
