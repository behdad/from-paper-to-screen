#!/usr/bin/env python3
"""Regenerate outlined TeX and METAFONT headings with pdfLaTeX and Poppler."""
from pathlib import Path
import subprocess

root = Path(__file__).resolve().parents[1]
work = root / 'previews' / 'knuth-logos'
work.mkdir(parents=True, exist_ok=True)
for name, face, logo in [('tex', 'cmr10', r'\TeX'),
                         ('metafont', 'logo10', 'METAFONT')]:
    source = r'''\documentclass{article}
\usepackage{xcolor,mflogo}
\begin{document}
\font\heading=FACE at 24pt
\setbox0=\hbox{\heading\color[HTML]{C84E4E}LOGO}
% Give both logos the same baseline and canvas, including room for the E.
\ht0=20pt
\dp0=6pt
\pdfpagewidth=\wd0
\pdfpageheight=\dimexpr\ht0+\dp0\relax
\hoffset=-1in
\voffset=-1in
\shipout\vbox{\offinterlineskip\hbox{\box0}}
\end{document}
'''.replace('LOGO', logo).replace('FACE', face)
    tex = work / f'{name}.tex'
    tex.write_text(source)
    subprocess.run(['pdflatex', '-interaction=nonstopmode', '-halt-on-error',
                    f'-output-directory={work}', str(tex)], check=True,
                   stdout=subprocess.DEVNULL)
    subprocess.run(['pdftocairo', '-svg', str(work / f'{name}.pdf'),
                    str(root / 'assets' / f'{name}-logo.svg')], check=True)
