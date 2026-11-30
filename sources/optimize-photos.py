#!/usr/bin/env python3
"""Make high-quality display JPEGs from selected photos and scans.

The original PNGs remain the masters. Only explicitly listed images are
converted; diagrams, proposal crops, and vectors are excluded. The One Ring
is encoded at full resolution against its card colour, at the user's request.
Requires ImageMagick. Run without arguments to regenerate all display photos.
"""
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent.parent
# Maximum dimensions and JPEG quality. No image is enlarged.
PHOTOS = {
    'heidelberg-press': (800, 800, 95),
    'childhood-family': (800, 800, 95),
    'childhood-sand': (800, 800, 95),
    'programming-competitions': (540, 540, 95),
    'khaled-hosny': (315, 315, 95),
    'werner-lemberg': (315, 315, 95),
    'cosimo-lupo': (315, 315, 95),
    'snowy-bridge-silver': (1600, 1600, 93),
    'behdad-portrait-timeline': (2400, 2400, 94),
    'calligraphy-workshop-no-onlookers': (1700, 1700, 93),
    'calligraphy-letterform-detail-warm': (2000, 2000, 95),
    'remington-typewriter-muted': (1700, 1700, 93),
    'motorbike-road': (1900, 1900, 93),
    'knuth-1965': (1400, 1400, 95),
    'knuth-2021': (1400, 1400, 95),
    'magnifying-glass-portrait': (1600, 1600, 95),
    'one-ring': (4096, 4096, 97),
    'jang-1947-contrast': (1063, 1479, 97),
    'jang-2026': (992, 1807, 97),
    'kawi-manuscript': (1278, 474, 97),
    'kawi-ka-row': (2478, 330, 97),
    'hafez-page': (320, 500, 97),
    'hafez-calligraphy-detail': (955, 478, 97),
    'gutenberg-page': (360, 500, 97),
    'gutenberg-type-detail': (1235, 624, 97),
}
JPEG_MASTERS = {'heidelberg-press', 'childhood-family', 'childhood-sand',
                'programming-competitions'}
names = [Path(name).stem for name in sys.argv[1:]] or PHOTOS
for name in names:
    width, height, quality = PHOTOS[name]
    source = ROOT / 'assets' / (name + ('.jpg' if name in JPEG_MASTERS else '.png'))
    target = ROOT / 'assets' / (name + '-display.jpg')
    subprocess.run([
        'magick', str(source), '-colorspace', 'sRGB',
        # Compensate JPEG/Typst colour rounding to match the rendered #F9F2F2 card.
        '-background', '#FBF3F3' if name == 'one-ring' else 'white',
        '-alpha', 'remove', '-alpha', 'off',
        '-resize', f'{width}x{height}>', '-sampling-factor', '4:4:4',
        '-quality', str(quality), '-strip', str(target),
    ], check=True)
    print(f'{name}: {source.stat().st_size:,} → {target.stat().st_size:,} bytes')

# Thumbnails have separate assets so their large slide versions stay unchanged.
# 300 ppi at the displayed size; preserve line art as PNG.
THUMBNAILS = {
    'rohingya-primer-detail': (360, 345, 'png'),
    'rohingya-chart': (360, 345, 'png'),
    'gutenberg-page': (150, 150, 'jpg'),
    'hafez-page': (150, 150, 'jpg'),
}
if len(sys.argv) == 1:
    for name, (width, height, extension) in THUMBNAILS.items():
        source = ROOT / 'assets' / (name + '.png')
        target = ROOT / 'assets' / (name + '-thumbnail.' + extension)
        subprocess.run([
            'magick', str(source), '-colorspace', 'sRGB',
            '-resize', f'{width}x{height}>',
            '-sampling-factor', '4:4:4', '-quality', '97',
            '-strip', str(target),
        ], check=True)
        print(f'{target.name}: {target.stat().st_size:,} bytes')
