#!/usr/bin/env python3
"""Render outlined Noto specimens; the committed SVG needs no runtime fonts.

Regenerate with the same HarfBuzz build used by render-specimens.py.
Text sources and font licenses are recorded in image-credits.txt.
"""

import argparse
import hashlib
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parent.parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--hb-view', default='/home/behdad/harfbuzz/build/util/hb-view')
parser.add_argument('--font-dir', type=Path, default=Path('/usr/share/fonts/google-noto'))
args = parser.parse_args()

# Autonyms from Unicode CLDR, except the Cree excerpt from The Works'
# Treaty 6 land acknowledgement. Ancient examples are sign samples, not prose.
specimens = [
    ('ᓀᐦᐃᔭᐤ ᐊᐢᑭᕀ', 'CanadianAboriginal', ['Plains Cree', 'Treaty 6 acknowledgement'], '#AD4141', '#F9EEEE'),
    ('ᏣᎳᎩ', 'Cherokee', ['Cherokee'], '#2B6865', '#EDF5F1'),
    ('ᱥᱟᱱᱛᱟᱲᱤ', 'OlChiki', ['Santali · Ol Chiki'], '#95612E', '#FBF3E7'),
    ('𞤆𞤵𞤤𞤢𞤪', 'Adlam', ['Fula · Adlam'], '#745280', '#F4EFF7'),
    ('ⵜⴰⵎⴰⵣⵉⵖⵜ', 'Tifinagh', ['Tamazight · Tifinagh'], '#2B6381', '#EDF3F8'),
    ('བོད་སྐད་', 'Tibetan', ['Tibetan'], '#AC4D3B', '#FBF0E9'),
    ('አማርኛ', 'Ethiopic', ['Amharic · Ethiopic'], '#6C713C', '#F3F4E9'),
    ('𒀭𒂗𒆠', 'Cuneiform', ['Cuneiform', 'sign sample'], '#95612E', '#FBF3E7'),
    ('𓂀𓆣𓇳𓋹', 'EgyptianHieroglyphs', ['Egyptian hieroglyphs', 'sign sample'], '#2B6865', '#EDF5F1'),
]

SVG = 'http://www.w3.org/2000/svg'
ET.register_namespace('', SVG)
ET.register_namespace('xlink', 'http://www.w3.org/1999/xlink')
def element(tag, **attrs):
    return ET.Element(f'{{{SVG}}}{tag}', {k: str(v) for k, v in attrs.items()})

art = element('svg', width=1080, height=660, viewBox='0 0 1080 660')
title = element('title')
title.text = 'Living languages and historic scripts, rendered with Noto fonts'
art.append(title)
font_paths = set()

with tempfile.TemporaryDirectory() as temp:
    def outlined(text, font, color, prefix, x, y, width, height, size=90, fit=True):
        font_paths.add(font)
        # Catch unsupported characters before committing a missing-glyph box.
        from fontTools.ttLib import TTFont
        with TTFont(font) as face:
            cmap = face.getBestCmap()
            assert all(ord(c) in cmap for c in text if not c.isspace()), (font, text)
        path = Path(temp) / f'{prefix}.svg'
        metrics = ['--ink', '--margin=2'] if fit else [
            '--font-extents=24,-6,0', '--margin=0',
        ]
        subprocess.run([
            args.hb_view, str(font), text, f'--font-size={size}', *metrics,
            '--background=none', f'--foreground={color[1:]}',
            '--output-format=svg', f'--output-file={path}',
        ], check=True)
        # HarfBuzz reuses glyph IDs between files: namespace every fragment.
        data = path.read_text()
        root = ET.fromstring(data)
        for node in root.iter():
            if 'id' in node.attrib:
                old = node.attrib['id']
                data = data.replace(f'"{old}"', f'"{prefix}-{old}"')
                data = data.replace(f'#{old}"', f'#{prefix}-{old}"')
        root = ET.fromstring(data)
        view = [float(v) for v in root.attrib['viewBox'].split()]
        # Fit specimens individually, but keep every label at one font size
        # and baseline regardless of its width, ascenders, or descenders.
        scale = min(width / view[2], height / view[3]) if fit else 1
        if not fit:
            assert view[2] <= width, f'Label too wide: {text}'
        root.attrib.update(
            x=str(x + (width - view[2] * scale) / 2),
            y=str(y + (height - view[3] * scale) / 2),
            width=str(view[2] * scale), height=str(view[3] * scale),
        )
        art.append(root)

    for i, (text, script, labels, color, background) in enumerate(specimens):
        x, y = (i % 3) * 360, (i // 3) * 220
        art.append(element('rect', x=x + 6, y=y + 6, width=348, height=208,
                           rx=18, fill=background))
        family = 'Serif' if script == 'Tibetan' else 'Sans'
        font = args.font_dir / f'Noto{family}{script}-Regular.ttf'
        outlined(text, font, color, f'specimen-{i}', x + 26, y + 32, 308, 100)
        for j, label in enumerate(labels):
            outlined(label, ROOT / 'fonts/PTSans-400-normal.ttf', '#555555',
                     f'label-{i}-{j}', x + 18, y + 151 + j * 28, 324, 23,
                     size=24, fit=False)

output = ROOT / 'assets/noto-script-collage.svg'
ET.ElementTree(art).write(output, encoding='unicode', xml_declaration=True)
print(output.relative_to(ROOT))
for font in sorted(font_paths):
    print(hashlib.sha256(font.read_bytes()).hexdigest(), font.name)
