#!/usr/bin/env python3
"""Render committed USE specimens; normal make needs no additional fonts."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--hb-view', default='/home/behdad/harfbuzz/build/util/hb-view')
parser.add_argument('--hb-shape', default='/home/behdad/harfbuzz/build/util/hb-shape')
parser.add_argument('--kawi-font', required=True)
parser.add_argument('--rohingya-font', default='/usr/share/fonts/google-noto/NotoSansHanifiRohingya-Regular.ttf')
parser.add_argument('--javanese-font', default='/usr/share/fonts/google-noto/NotoSansJavanese-Regular.ttf')
args = parser.parse_args()
root = Path(__file__).resolve().parent.parent
for slug, font, word, script, language in (
    ('hanifi-rohingya', args.rohingya_font, '𐴌𐴟𐴇𐴥𐴝𐴚𐴒𐴙𐴝', 'Rohg', 'rhg'),
    ('kawi', args.kawi_font, '𑼆𑼥𑽂𑼣𑽂𑼬𑼦𑼸𑼬', 'Kawi', 'kaw'),
    ('javanese', args.javanese_font, 'ꦏꦿꦠꦺꦴꦤ꧀', 'Java', 'jv'),
):
    options = [font, word, f'--script={script}', f'--language={language}']
    shaped = json.loads(subprocess.check_output([
        args.hb_shape, *options, '--output-format=json', '--no-glyph-names'
    ], text=True))
    assert shaped and all(g['g'] != 0 for g in shaped), slug
    trace = subprocess.run([args.hb_shape, *options, '--trace'], capture_output=True, text=True, check=True)
    assert 'start reordering USE' in trace.stdout + trace.stderr, slug
    subprocess.run([
        args.hb_view, *options, '--font-size=100', '--variations=wght=400',
        '--ink', '--margin=4', '--background=none', '--foreground=333333',
        '--output-format=svg', f'--output-file={root / "assets" / ("use-" + slug + ".svg")}',
    ], check=True)
    print(slug, 'USE verified; no missing glyphs;', 'font SHA256', hashlib.sha256(Path(font).read_bytes()).hexdigest())
