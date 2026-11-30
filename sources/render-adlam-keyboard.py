#!/usr/bin/env python3
"""Draw Microsoft's unshifted Adlam keyboard with outlined Noto key legends.

Assignments and relative key widths transcribed from:
https://learn.microsoft.com/en-us/globalization/keyboards/kbdadlm.html
This is a keyboard-layout illustration, not a photograph of a manufactured unit.
"""

import argparse
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parent.parent
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--hb-view', default='/home/behdad/harfbuzz/build/util/hb-view')
parser.add_argument('--font-dir', type=Path, default=Path('/usr/share/fonts/google-noto'))
args = parser.parse_args()

# Each item is (legend, relative width); wide modifiers follow the source's
# ISO layout. Non-ASCII punctuation is deliberately preserved.
rows = [
    [('`', 1)] + [(chr(c), 1) for c in range(0x1E951, 0x1E95A)]
        + [('𞥐', 1), ('-', 1), ('=', 1), ('Backspace', 2)],
    [('Tab', 1.5)] + [(chr(c), 1) for c in
        [0x1E93B, 0x1E931, 0x1E92B, 0x1E92A, 0x1E93C, 0x1E934,
         0x1E935, 0x1E92D, 0x1E92E, 0x1E928, 0x1E93D, 0x1E939]] + [('«', 1.5)],
    [('Caps Lock', 2)] + [(chr(c), 1) for c in
        [0x1E922, 0x1E927, 0x1E923, 0x1E92C, 0x1E93A, 0x1E938,
         0x1E936, 0x1E933, 0x1E924, 0x204F, 0x1E94B]] + [('Enter', 2.05)],
    [('Shift', 1.5), ('»', 1)] + [(chr(c), 1) for c in
        [0x1E92F, 0x1E930, 0x1E937, 0x1E929, 0x1E926, 0x1E932, 0x1E925,
         0x2E41, 0x002E, 0x002F]] + [('Shift', 2.6)],
    [('Ctrl', 2), ('Alt', 2), ('', 7.7), ('AltGr', 2), ('Ctrl', 2)],
]

SVG = 'http://www.w3.org/2000/svg'
ET.register_namespace('', SVG)
ET.register_namespace('xlink', 'http://www.w3.org/1999/xlink')
def el(tag, **attrs):
    return ET.Element(f'{{{SVG}}}{tag}', {k: str(v) for k, v in attrs.items()})

art = el('svg', width=1320, height=440, viewBox='0 0 1320 440')
art.append(el('rect', x=0, y=5, width=1320, height=435, rx=24, fill='#BEBBB8'))
art.append(el('rect', x=0, y=0, width=1320, height=430, rx=24, fill='#DEDBD7'))

with tempfile.TemporaryDirectory() as temp:
    for r, row in enumerate(rows):
        gap, inner = 8, 1280
        unit = (inner - (len(row) - 1) * gap) / sum(w for _, w in row)
        x, y = 20, 18 + r * 79
        for k, (legend, weight) in enumerate(row):
            width = weight * unit
            modifier = len(legend) > 1 or not legend
            fill = '#E8E3DE' if modifier else '#FFFDFA'
            art.append(el('rect', x=x, y=y+5, width=width, height=71,
                          rx=9, fill='#A9A5A0'))
            art.append(el('rect', x=x, y=y, width=width, height=69,
                          rx=9, fill=fill, stroke='#C1BBB5', **{'stroke-width': 1}))
            if legend:
                adlam = any(0x1E900 <= ord(c) <= 0x1E95F for c in legend)
                font = (args.font_dir / 'NotoSansAdlam-Regular.ttf') if adlam else (
                    ROOT / 'fonts/PTSans-400-normal.ttf' if modifier else
                    args.font_dir / 'NotoSans-Regular.ttf')
                path = Path(temp) / 'key.svg'
                subprocess.run([
                    args.hb_view, str(font), legend,
                    f'--font-size={26 if modifier else 44}', '--ink', '--margin=2',
                    '--background=none', '--foreground=333333',
                    '--output-format=svg', f'--output-file={path}',
                ], check=True)
                data = path.read_text()
                root = ET.fromstring(data)
                prefix = f'key-{r}-{k}'
                for n in root.iter():
                    if 'id' in n.attrib:
                        old = n.attrib['id']
                        data = data.replace(f'"{old}"', f'"{prefix}-{old}"')
                        data = data.replace(f'#{old}"', f'#{prefix}-{old}"')
                root = ET.fromstring(data)
                vb = [float(v) for v in root.get('viewBox').split()]
                scale = min(1, (width - 12) / vb[2], 46 / vb[3])
                root.attrib.update(x=str(x + (width-vb[2]*scale)/2),
                                   y=str(y + (69-vb[3]*scale)/2),
                                   width=str(vb[2]*scale), height=str(vb[3]*scale))
                art.append(root)
            x += width + gap

output = ROOT / 'assets/adlam-keyboard.svg'
ET.ElementTree(art).write(output, encoding='unicode', xml_declaration=True)
print(output.relative_to(ROOT))
