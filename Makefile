.PHONY: all watch preview optimize-photos optimize-pngs

all: from-paper-to-screen.pdf

from-paper-to-screen.pdf: slides.typ theme.typ Makefile $(wildcard assets/*) $(wildcard fonts/*.ttf)
	typst compile --font-path fonts slides.typ from-paper-to-screen.pdf

# Display JPEGs are tracked, so a normal build still needs only Typst.
optimize-photos:
	python sources/optimize-photos.py

# Lossless PNG optimisation; requires OptiPNG.
optimize-pngs:
	python sources/optimize-pngs.py

watch:
	typst watch --font-path fonts slides.typ from-paper-to-screen.pdf

preview:
	mkdir -p previews
	typst compile --font-path fonts --format png --ppi 110 slides.typ 'previews/slide-{p}.png'
