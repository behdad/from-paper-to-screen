#!/usr/bin/env python3
"""Generate the slides QR with Segno (pip install segno), vector logo and H ECC."""
from pathlib import Path
import xml.etree.ElementTree as ET
import segno

root = Path(__file__).resolve().parent.parent
url = 'https://behdad.org/doc/from-paper-to-screen'
qr = segno.make(url, error='H', micro=False)
assert qr.error == 'H'
matrix = list(qr.matrix)
n = len(matrix)
border = 4
size = n + 2 * border
svg = ET.Element('svg', xmlns='http://www.w3.org/2000/svg', viewBox=f'0 0 {size} {size}')
ET.SubElement(svg, 'title').text = url
ET.SubElement(svg, 'rect', width=str(size), height=str(size), fill='#ffffff')
path = ''.join(f'M{x+border} {y+border}h1v1h-1z' for y,row in enumerate(matrix) for x,on in enumerate(row) if on)
ET.SubElement(svg, 'path', d=path, fill='#333333')
logo_width = n * .2
patch_width = logo_width + 2
patch_xy = (size-patch_width)/2
ET.SubElement(svg, 'rect', x=str(patch_xy), y=str(patch_xy), width=str(patch_width), height=str(patch_width), fill='#ffffff')
logo_xy = (size-logo_width)/2
logo = ET.parse(root/'assets/logo-harfbuzz.svg').getroot()
group = ET.SubElement(svg, 'g', transform=f'translate({logo_xy},{logo_xy}) scale({logo_width/682.667})', fill='#333333')
for child in logo:
    group.append(child)
ET.ElementTree(svg).write(root/'assets/slides-qr.svg', encoding='unicode')
print(f'{url}: version {qr.version}, ECC {qr.error}, {n} modules, logo 20% of code width')
