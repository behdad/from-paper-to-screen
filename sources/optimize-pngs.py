#!/usr/bin/env python3
"""Generate the display-size cube, then losslessly optimise slide PNGs."""
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parent.parent
# Preserve the full-resolution cube master; 1200 pixels gives about 393 ppi.
subprocess.run([
    'magick', str(ROOT / 'assets/noordzij-cube.png'),
    '-resize', '1200x1200>', '-strip',
    str(ROOT / 'assets/noordzij-cube-display.png'),
], check=True)
assets = sorted(set(re.findall(r'assets/[^"\s]+\.png',
                              (ROOT / 'slides.typ').read_text())))
for name in assets:
    path = ROOT / name
    if path.is_file():
        before = path.stat().st_size
        subprocess.run(['optipng', '-o4', '-quiet', str(path)], check=True)
        print(f'{path.name}: {before:,} → {path.stat().st_size:,} bytes')
