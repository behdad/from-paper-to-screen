// Build: make (or: typst compile --font-path fonts slides.typ from-paper-to-screen.pdf)
// Rebuild on every save: make watch
// Working draft: allow roughly 30 minutes, plus discussion; shorten by skipping
// the optional historical/technical details in the speaking route.
// Source annotations contain references; main slides omit citation footers.

#import "theme.typ": *
#show: deck

#let rohingya = "https://unicode.org/L2/L2015/15278-hanifi-rohingya.pdf"
#let kawi = "https://www.unicode.org/L2/L2020/20284r-kawi.pdf"
#let rupee = "https://www.unicode.org/L2/L2010/10249r-n3862r-rupee.pdf"
#let reiwa = "https://unicode.org/L2/L2019/19094-japan-era-name.pdf"
#let article = "https://www.tug.org/TUGboat/tb47-1/tb145esfahbod-harfbuzz.pdf"
#let anniversary = "https://behdad.org/doc/harfbuzz-at-20-all-you-ever-wanted-slides.pdf"
#let indic-study = "https://behdad.org/doc/harfbuzz-study-indic-shaper"
#let indic-grammar = "https://github.com/harfbuzz/harfbuzz/blob/main/src/hb-ot-shaper-indic-machine.rl"
#let personal-story = "https://behdad.org/writing/story"
#let resume = "https://behdad.org/resume/"
#let farsitex-paper = "https://behdad.org/doc/farsitex-paper.pdf"
#let text2024 = "https://behdad.org/doc/text2024/"
#let borders = "https://behdad.org/doc/fonts-without-borders-slides.pdf"
#let closing-circle = "https://behdad.org/doc/unicode-opentype-and-fonts-slides.pdf"
#let eteraz = "https://medium.com/@eteraz/the-death-of-the-urdu-script-9ce935435d90"
#let azeemi = "https://azeemi.medium.com/an-open-letter-to-tim-cook-and-jonathan-ive-be38cf88d8ee"
#let hafez-manuscript = "https://en.wikipedia.org/wiki/File:DivanofHafez3.jpg"
#let gutenberg-image = "https://commons.wikimedia.org/wiki/File:Gutenberg-bible.jpg"
#let gutenberg-type = "https://online-exhibitions.library.columbia.edu/exhibits/show/type_to_print/gutenberg/biblia_latina"
#let guidelines = "https://cla.unicode.org/guidelines"
#let properties = "https://www.unicode.org/pending/properties.html"
#let versions = "https://www.unicode.org/versions/"
#let use = "https://learn.microsoft.com/en-us/typography/script-development/use"
#let keyboards = "https://cldr.unicode.org/index/process/keyboard-repository-process"
#let support = "https://cldr.unicode.org/index/language-support-levels"
#let webfonts = "https://developer.mozilla.org/en-US/docs/Learn_web_development/Core/Text_styling/Web_fonts"
#let variations = "https://learn.microsoft.com/en-us/typography/opentype/spec/otvaroverview"
#let color-fonts = "https://learn.microsoft.com/en-us/typography/opentype/spec/colr"
#let boring = "https://github.com/harfbuzz/boring-expansion-spec"
#let color-specimens = "https://github.com/googlefonts/color-fonts"

// Cover. Keep the title lowercase.
#cover([from paper\ to screen], persian-title: [از کاغذ\ تا صفحه], subtitle: ([HarfBuzz], [and the shaping of digital text]), persian-subtitle: ([حرف‌باز], [و چیدمان متن دیجیتال]))

// Orient the audience before beginning the personal story.
#slide[the plan][
  #place(top + right, dx: 0.57in, dy: -0.42in,
    box(width: 5.8in, height: 6.4in, radius: (top-right: 8pt, bottom-left: 8pt, rest: 0pt), clip: true)[
      #place(top + right, image("assets/snowy-bridge-silver-display.jpg", width: 8.4974in, height: 6.4in, fit: "cover", alt: "An upright crop from the right side of a snowy bridge photograph, keeping the white arch above and footprints along the path below, with a subtle silver-toned colour treatment."))
    ])
  #v(10pt)
  #block(width: 7.5in)[
  #grid(
    columns: (55pt, 1fr), row-gutter: 24pt, column-gutter: 20pt,
    text(size: 40pt, fill: accent)[01],
    text(font: "Playfair Display", size: 33pt)[why listen to me],
    text(size: 40pt, fill: accent)[02],
    text(font: "Playfair Display", size: 33pt)[from paper to Unicode],
    text(size: 40pt, fill: accent)[03],
    text(font: "Playfair Display", size: 33pt)[from Unicode to glyphs],
    text(size: 40pt, fill: accent)[04],
    text(font: "Playfair Display", size: 33pt)[from glyphs to users],
  )
  ]
]

// Two slides give the personal trajectory; fuller stories stay in the notes.
#{
  pagebreak(weak: true)
  place(top + right, dx: 0.57in, dy: -0.42in,
    photo("assets/childhood-red-suit.jpg", top-right: 8pt, width: 4.8in, height: 6.4in, fit: "cover", alt: "A childhood photograph of Behdad in a red winter suit on the beach."))
  v(1fr)
  block(width: 7.5in)[
    #text(font: "Playfair Display", size: 92pt, fill: accent)[01]
    #v(20pt)
    #text(font: "Anton", size: 56pt, fill: ink)[why listen to me]
    #v(22pt)
    #text(size: 25pt, fill: muted)[a print shop, Persian typesetting, and software]
  ]
  v(1fr)
}
#slide(section: [01 / why listen to me])[from print shop to open source software][
  #let milestone(year, title, body, height: 2.65in, picture: none, picture-width: 55%) = block(
    width: 100%, height: height, inset: 0pt,
    stroke: 0.7pt + rule, radius: 4pt, clip: true, breakable: false,
  )[
    #if picture != none {
      place(top + right, photo(picture.at(0),
        radius: 0pt, width: picture-width, height: height,
        fit: "cover", alt: picture.at(1)))
    }
    #block(width: if picture == none { 100% } else { 100% - picture-width }, inset: 12pt)[
      #text(size: 18pt, fill: muted, year)
      #v(6pt)
      #text(font: "Playfair Display", size: if picture == none { 24pt } else { 22pt }, fill: accent, title)
    ]
    #place(bottom + left, dx: 12pt, dy: -12pt,
      block(width: if picture == none { 100% - 24pt } else { 100% - picture-width - 24pt },
        text(size: if picture == none { 20pt } else { 18pt }, body)))
  ]
  #v(4pt)
  #grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 18pt, row-gutter: 14pt,
    milestone([1982], [born], [Sari, northern Iran],
      picture: ("assets/childhood-family-display.jpg", "A family photograph supplied by Behdad for his birth milestone.")),
    milestone([1990], [print shop], [Family of printers and calligraphers],
      picture: ("assets/heidelberg-press-display.jpg", "An Original Heidelberg printing press displayed in a museum; illustrative photograph supplied by Behdad.")),
    milestone([1991], [IBM PC], [Self-taught computer programmer],
      picture: ("assets/childhood-sand-display.jpg", "A childhood photograph of Behdad drawing in the sand.")),
    milestone([1997], [high school], [Programming\ competitions], height: 1.8in, picture-width: 40%,
      picture: ("assets/programming-competitions-display.jpg", "Behdad at a computer during a programming competition, photograph supplied by Behdad.")),
    milestone([1998], [FarsiTeX], [Roozbeh: TeX, Unicode, and open source software], height: 1.8in),
    milestone([2000], [FarsiWeb], [Make Persian work\ on the internet], height: 1.8in),
  )
  #v(6pt)
  #text(size: 10pt, fill: muted)[Press photo: © Clemens Pfeiffer, Vienna · Deutsches Museum, 2006 · via #link("https://commons.wikimedia.org/wiki/File:Heidelberg-Tiegel-Deutsches-Museum.jpg")[Wikimedia Commons]]
  #source[#link(personal-story)[Behdad’s Story] · #link(article)[TUGboat article], conclusion · #link(farsitex-paper)[FarsiTeX and the Iranian TeX Community], Fig. 2 / PDF p. 4 · dates supplied by Behdad.]
]

#slide(section: [01 / why listen to me])[from open source software to Big Tech][
  #v(4pt)
  #align(center, grid(
    columns: (135pt, 215pt), row-gutter: 16pt, column-gutter: 24pt,
    align: left + horizon,
    text(size: 21pt, fill: muted)[2003–2006],
    text(font: "Playfair Display", size: 26pt, fill: accent)[GNOME],
    text(size: 21pt, fill: muted)[2006–2010],
    text(font: "Playfair Display", size: 26pt, fill: accent)[Red Hat],
    text(size: 21pt, fill: muted)[2010–2019],
    text(font: "Playfair Display", size: 26pt, fill: accent)[Google],
    text(size: 21pt, fill: muted)[2019–2020],
    text(font: "Playfair Display", size: 26pt, fill: accent)[Facebook],
    text(size: 21pt, fill: muted)[since 2021],
    text(font: "Playfair Display", size: 26pt, fill: accent)[independent],
  ))
  #v(6pt)
  #align(center, image("assets/behdad-portrait-timeline-display.jpg", width: 85%, alt: "Portraits of Behdad from 2001 to 2026, arranged chronologically."))
  #v(4pt)
  #align(center, text(size: 20pt, fill: muted)[how I lost all my hair building a 25-year career out of my passion:])
  #v(8pt)
  #align(center)[#takeaway[Make writing systems usable. Make the tools open.]]
  #source[#link(resume)[Résumé], education and work history · #link(personal-story)[Behdad’s Story].]
]

#{
  pagebreak(weak: true)
  place(top + right, dx: 0.57in, dy: -0.42in,
    photo("assets/calligraphy-workshop-no-onlookers-display.jpg", top-right: 8pt, width: 6.7in, height: 6.4in, fit: "cover", alt: "Two calligraphers working on large sheets of paper across a studio wall and floor. User-supplied photograph edited to remove peripheral onlookers."))
  v(1fr)
  block(width: 5.4in)[
    #text(font: "Playfair Display", size: 92pt, fill: accent)[02]
    #v(20pt)
    #text(font: "Anton", size: 56pt, fill: ink)[from paper\ to Unicode]
    #v(22pt)
    #text(size: 25pt, fill: muted)[people, evidence, and the work behind an encoding]
  ]
  v(1fr)
}

// Handwritten evidence from an actual technical proposal.
// Pandey, L2/15-278, Fig. 14, printed/PDF p. 27.
#slide(section: [02 / evidence])[it begins with people][
  #grid(
    columns: (1.15fr, 1fr), gutter: 38pt,
    [
      #text(size: 22pt)[
        Script experts and historians.\
        Scholars of minority writing systems.\
        The communities who use them.\
        Governments and experts they commission.
      ]
      #v(20pt)
      #text(size: 20pt)[Proposals have to establish documented use, a stable repertoire, and a need to exchange text digitally.]
    ],
    [
      #align(center, image("assets/rohingya-primer-detail.png", height: 4.55in, alt: "Three complete handwritten passages from a Hanifi Rohingya primer, reproduced as evidence in the 2015 Unicode proposal."))
      #v(7pt)
      #caption[Hanifi Rohingya primer · excerpt, 2015 proposal]
    ],
  )
  #source[#link(rohingya)[Pandey, L2/15-278, Fig. 14, p. 27] (cropped) · #link(guidelines)[Unicode proposal criteria].]
]

// Identity versus glyph variation, using Kawi manuscript evidence.
// Manuscript: Fig. 10, printed p. 23 / PDF p. 24; table: PDF p. 41.
#slide(section: [02 / repertoire])[evidence becomes a repertoire][
  #grid(
    columns: (1fr, 1fr), gutter: 28pt,
    [
      #text(size: 27pt, weight: "bold")[What counts as a character?]
      #v(15pt)
      #text(size: 22pt)[Which differences distinguish characters?]
      #v(12pt)
      #text(size: 22pt)[Which are different ways of writing the same character?]
      #v(16pt)
      #text(size: 19pt, fill: muted)[Kawi: compare manuscripts and inscriptions across sources.]
    ],
    [
      #image("assets/kawi-manuscript-display.jpg", width: 100%, height: 1.75in, fit: "contain", alt: "Two leaves of the Sang Hyang Raga Dewata manuscript, reproduced in the Kawi encoding proposal.")
      #v(8pt)
      #caption[Sang Hyang Raga Dewata manuscript]
    ],
  )
  #v(22pt)
  #image("assets/kawi-ka-row-display.jpg", width: 100%, alt: "One enlarged row of the Kawi proposal’s attestation table: KA in six manuscript and inscription sources, with their source identifiers preserved.")
  #v(8pt)
  #caption[One character, KA · six attested forms across sources]
  #source[#link(kawi)[Perdana & Nurwansah, L2/20-284R (2020), Fig. 10 / p. 23 and appendix / PDF p. 41] (cropped).]
]

// These are historical draft snapshots, not the current UCD.
#slide(section: [02 / properties])[characters need technical properties][
  #grid(
    columns: (0.85fr, 1.65fr), gutter: 30pt,
    [
      // Vector annotation over the unaltered 450 × 792 pixel chart.
      #let chart-height = 4.25in
      #let chart-pixel = chart-height / 792
      #align(center, block(width: 450 * chart-pixel, height: chart-height)[
        #place(top + left, image("assets/rohingya-chart.png", height: chart-height, alt: "The top six rows of the proposed Hanifi Rohingya code chart. A red outline identifies the first cell, U+10D00, discussed alongside it."))
        #place(top + left, dx: 52 * chart-pixel, dy: 64 * chart-pixel,
          rect(width: 96 * chart-pixel, height: 120 * chart-pixel, fill: none, stroke: 1.5pt + accent))
      ])
      #v(10pt)
      #caption[Proposed character chart\ Hanifi Rohingya, 2015]
    ],
    [
      #text(size: 24pt, weight: "bold")[Unicode Character Database (UCD)]
      #v(14pt)
      #text(size: 19pt, fill: muted)[Read one proposed entry: U+10D00, the chart’s first letter.]
      #v(12pt)
      #block(width: 100%, inset: 14pt, fill: pale, stroke: 0.5pt + rule, radius: 4pt)[
        #text(font: "Roboto Mono", size: 16pt)[10D00;HANIFI ROHINGYA LETTER A;Lo;0;AL;…]
      ]
      #v(17pt)
      #grid(
        columns: (1fr, 1.4fr), row-gutter: 12pt, column-gutter: 18pt,
        text(size: 21pt, weight: "bold")[Name], text(size: 21pt)[Hanifi Rohingya letter A],
        text(size: 21pt, weight: "bold")[Category], text(size: 21pt)[Lo · other letter],
        text(size: 21pt, weight: "bold")[Combining class], text(size: 21pt)[0 · base class],
        text(size: 21pt, weight: "bold")[Direction], text(size: 21pt)[AL · right-to-left bidi behaviour],
      )
      #v(20pt)
      #text(size: 20pt, fill: muted)[These fields become data that software can use.]
    ],
  )
  #source[#link(rohingya)[L2/15-278, §4.1 / p. 8 and proposed chart / PDF p. 12] (excerpts) · #link(properties)[Unicode property guidelines].]
]

// Repeated expert review, then standardization and release.
// If mentioning Klingon, say it remains unencoded. Avoid a blanket ban on
// invented scripts: documented use, stability, and interchange are the criteria.
#slide(section: [02 / review])[review, revise, repeat][
  #grid(
    columns: (1fr, 58pt, 1fr), align: horizon, gutter: 12pt,
    card([proposal authors], [Community knowledge, evidence, repertoire, and properties.], height: 1.9in),
    text(size: 40pt, fill: accent)[↔],
    card([expert reviewers], [Unicode working groups and the Unicode Technical Committee.], height: 1.9in),
  )
  #v(22pt)
  #grid(
    columns: (1fr, 34pt, 1fr), align: horizon, gutter: 12pt,
    stage([approval and standardization], [after the review questions are resolved]), arrow,
    stage([Unicode release], [normally an annual major version]),
  )
  #v(17pt)
  #text(size: 22pt)[
    A proposal may go through several rounds before acceptance.
  ]
  #v(12pt)
  #text(size: 18pt)[
    Hanifi Rohingya: 2015 proposal → in Unicode 2018 · Kawi: 2020 proposal → in Unicode 2022
  ]
  #source[#link("https://www.unicode.org/faq/char_proposal.html")[Unicode proposal FAQ] · #link(versions)[Unicode release schedule] · #link(rohingya)[Hanifi Rohingya proposal, 27 October 2015] · #link("https://www.unicode.org/versions/Unicode11.0.0/")[Unicode 11, 5 June 2018] · #link(kawi)[Kawi proposal, December 2020] · #link("https://www.unicode.org/versions/Unicode15.0.0/")[Unicode 15, 13 September 2022].]
]

// 令和 uses existing characters; ㋿ is the added square symbol.
// Unicode 12.1 added exactly one character. These dates are historical (2019).
#slide(section: [02 / a special release])[a release for one character · 2019][
  #grid(
    columns: (0.9fr, 1.4fr), gutter: 34pt,
    [
      #block(height: 1.3in, text(font: "Noto Sans JP", size: 78pt)[㋿])
      #v(8pt)
      #text(size: 25pt, weight: "bold")[U+32FF]
      #v(8pt)
      #text(size: 18pt)[SQUARE ERA NAME REIWA]
      #v(13pt)
      #text(size: 20pt)[One square symbol for the era name #text(font: "Noto Sans JP")[令和].]
    ],
    [
      #text(size: 22pt, weight: "bold")[Japan’s proposal to Unicode]
      #v(12pt)
      #plate[
        #image("assets/reiwa-date.png", width: 2.1in, alt: "The proposal’s original date line: April 1, 2019.")
        #v(18pt)
        #image("assets/reiwa-name.png", width: 100%, alt: "The proposal’s original character-name line: 32FF, square placeholder glyph, SQUARE ERA NAME REIWA.")
      ]
      #v(8pt)
      #caption[Two excerpts · Japan National Body · L2/19-094]
      #v(16pt)
      #text(size: 22pt)[Unicode 12.1 added exactly this one character in a special minor release.]
    ],
  )
  #v(17pt)
  #grid(
    columns: (1fr, 1fr, 1fr), gutter: 16pt,
    stage([1 April], [era name announced]),
    stage([1 May], [Reiwa era begins]),
    stage([7 May], [Unicode 12.1 released]),
  )
  #source[#link(reiwa)[Japan National Body, L2/19-094, p. 1] (excerpts) · #link("https://www.unicode.org/versions/Unicode12.1.0/")[Unicode 12.1 release].]
]

// A definition through a visual example; no Unicode refresher needed.
#{
  pagebreak(weak: true)
  place(top + right, dx: 0.57in, dy: -0.42in,
    box(width: 6.28125in, height: 6.0in, radius: (top-right: 8pt, bottom-left: 8pt, rest: 0pt), clip: true)[
      #place(top + right, dx: 0.4in, image("assets/calligraphy-letterform-detail-warm-display.jpg", width: 8in, height: 6.0in, fit: "cover", alt: "A crop centered on the main hand-drawn calligraphic letter on subtly pink paper, shifted left within the source photograph to give the letter more room."))
    ])
  v(1fr)
  block(width: 5.4in)[
    #text(font: "Playfair Display", size: 92pt, fill: accent)[03]
    #v(20pt)
    #text(font: "Anton", size: 56pt, fill: ink)[from Unicode\ to glyphs]
    #v(22pt)
    #text(size: 25pt, fill: muted)[how characters become the shapes you read]
  ]
  v(1fr)
}
// A starting model for early text systems, rather than a universal date cutoff.
#slide(section: [03 / from Unicode to glyphs])[the typewriter model][
  #grid(columns: (1fr, 5.6in), gutter: 28pt, align: horizon,
  [
  #takeaway[Pick a shape. Place it. Advance.]
  #v(32pt)
  #align(center, grid(
    columns: (1fr, 1fr, 1fr, 1fr), gutter: 8pt,
    ..("T", "Y", "P", "E").map(letter => block(
      width: 100%, height: 1.25in, inset: 8pt, fill: pale,
      stroke: 0.5pt + rule, radius: 4pt,
      align(center + horizon, text(font: "Roboto Mono", size: 57pt, letter)),
    )),
  ))
  #v(29pt)
  #text(size: 23pt)[Each letter is placed by itself. Its neighbours don’t matter.]
  ],
  move(dy: -10pt, box(width: 5.6in, height: 4.85in, radius: 8pt, clip: true)[
    #place(top + left, dx: -0.7317in, dy: -0.40in,
      image("assets/remington-typewriter-muted-display.jpg", width: 7.1871in, height: 5.4086in, fit: "cover", alt: "A black Remington Rand manual typewriter with round letter keys, typebars, ribbon spools, and carriage, with tabletop visible above and below, cropped from a photograph supplied by Behdad and with saturation reduced by a quarter."))
  ]),
  )
]

// A pre-Unicode example of programmable composition and type design.
#slide(section: [03 / from Unicode to glyphs])[Don Knuth’s personal itch][
  #text(size: 24pt)[In 1977, dissatisfied with the typesetting of his books,  Donald Knuth began building his own tools.]
  #let tool-card(title, description) = block(
    width: 100%, height: 1.15in, inset: 12pt, fill: pale,
    stroke: 0.5pt + rule, radius: 5pt, breakable: false,
  )[
    #box(height: 31.083pt, align(bottom, title))
    #v(4pt)
    #text(size: 21pt, description)
  ]
  #v(10pt)
  #grid(
    columns: (1fr, 1fr), gutter: 22pt,
    tool-card(image("assets/tex-logo.svg", width: 53.3988pt, alt: "TeX, in Computer Modern with its traditional lowered E"), [Paragraphs, pages, and mathematics.]),
    tool-card(image("assets/metafont-logo.svg", width: 147.2868pt, alt: "METAFONT, in Knuth’s original logo font"), [Letterforms generated by programs.]),
  )
  #v(10pt)
  #grid(
    columns: (1fr, 3in), gutter: 12pt, align: top,
    [
      #text(size: 21pt)[Sophisticated scientific typesetting, before Unicode.]
      #v(10pt)
      #text(size: 21pt)[Mostly Latin-centric, with rich mathematical notation.]
      #v(18pt)
      #text(font: "New Computer Modern Math", size: 34pt)[$ x = frac(-b ± sqrt(b^2 - 4 a c), 2 a) $]
    ],
    move(dx: 10pt, block(breakable: false)[
      #align(center, grid(columns: (auto, auto), gutter: 16pt, align: bottom,
        image("assets/tex-bibby.svg", height: 2.2in, alt: "Duane Bibby’s TeX lion mascot."),
        image("assets/meta-bibby.svg", height: 2.2in, alt: "Duane Bibby’s Meta lioness mascot for METAFONT."),
      ))
      #v(8pt)
      #align(center, text(size: 10pt, fill: muted)[Drawings: © Duane Bibby\ #link("https://www-cs.stanford.edu/~knuth/graphics.html")[Knuth’s downloadable graphics]])
    ]),
  )
  #source[#link("https://cs.stanford.edu/~knuth/dt.html")[Knuth: Digital Typography] · #link("https://cs.stanford.edu/~knuth/abcde.html")[Computers and Typesetting] · #link("https://www.youtube.com/watch?v=cxgt_R-TpVo")[Knuth’s account of beginning TeX in 1977].]
]

// Bidi is resolved by the layout stack before directional runs are shaped.
#slide(section: [03 / from Unicode to glyphs])[Arabic brings bidirectional text][
  #text(size: 24pt)[Logical order and display order can differ.]
  #v(24pt)
  #block(width: 100%, inset: 20pt, fill: pale, radius: 4pt)[
    // Visual run order, left to right; each Persian run retains RTL shaping.
    // Logical sentence: حرف‌باز (HarfBuzz) نسخه‌ی ۱۵ منتشر شد.
    #align(center, grid(
      columns: (auto, auto, auto, auto, auto), column-gutter: 10pt,
      row-gutter: 8pt, align: center,
      ..(
        ([منتشر شد.], "Noto Naskh Arabic", rtl),
        ([۱۵], "Noto Naskh Arabic", ltr),
        ([نسخه‌ی], "Noto Naskh Arabic", rtl),
        ([(HarfBuzz)], "PT Sans", ltr),
        ([حرف‌باز], "Noto Naskh Arabic", rtl),
      ).map(run => text(font: run.at(1), size: 39pt, top-edge: 0.8em, bottom-edge: 0.2em, dir: run.at(2), lang: "fa", run.at(0))),
      ..([←], [→], [←], [→], [←]).map(direction =>
        text(size: 26pt, fill: accent, direction)),
    ))
  ]
  #v(26pt)
  #grid(
    columns: (1fr, 1fr, 1fr), gutter: 22pt,
    card([Latin], [left to right], height: 1.35in),
    card([Arabic script], [right to left], height: 1.35in),
    card([digits], [left to right], height: 1.35in),
  )
  #v(24pt)
  #takeaway[Another layer works out the directions. HarfBuzz shapes each piece.]
  #source[#link("https://www.unicode.org/reports/tr9/")[Unicode Bidirectional Algorithm] · #link("https://harfbuzz.github.io/what-harfbuzz-doesnt-do.html")[HarfBuzz Manual: bidi and run segmentation].]
]

// Actual HarfBuzz output from one font, with joining features disabled/enabled.
#slide(section: [03 / from Unicode to glyphs])[Arabic letters change shape to join][
  #text(size: 24pt)[The same Unicode letters: KAF, TEH, BEH.]
  #v(22pt)
  #grid(
    columns: (1fr, 1fr), gutter: 35pt,
    [
      #eyebrow[joining off]
      #v(10pt)
      #align(center, image("assets/arabic-unjoined.svg", height: 1.8in, alt: "The Arabic letters kaf, teh, beh laid out right to left with their contextual joining features disabled."))
    ],
    [
      #eyebrow[joining on]
      #v(10pt)
      #align(center, image("assets/arabic-joined.svg", height: 1.8in, alt: "The same three Arabic letters in their joined forms, shaped with HarfBuzz."))
    ],
  )
  #v(8pt)
  #caption[Noto Naskh Arabic · the same Unicode letters and font]
  #v(22pt)
  #text(size: 22pt)[Each letter’s shape depends on its neighbours.]
  #v(18pt)
  #takeaway[Turning logical text into visual shapes is called text shaping.]
  #source[#link("https://learn.microsoft.com/en-us/typography/script-development/arabic")[Microsoft: Arabic shaping] · #link("https://www.unicode.org/standard/principles.html")[Unicode: characters and glyphs] · actual HarfBuzz output; only joining-related features differ.]
]

// HarfBuzz shapes a run. Paragraph direction, line breaking, and rasterization
// involve other components of the text stack.
#slide(section: [03 / from Unicode to glyphs])[HarfBuzz brings the pieces together][
  #grid(
    columns: (1fr, 34pt, 1fr, 34pt, 1fr), align: horizon, gutter: 7pt,
    stage([Unicode + font], [characters, glyphs, and typographic rules]), arrow,
    stage([HarfBuzz], [script logic, substitution, and positioning]), arrow,
    stage([positioned glyphs], [ready for a renderer]),
  )
  #v(16pt)
  #grid(
    columns: (1fr, 1fr), gutter: 35pt,
    [
      #eyebrow[without shaping]
      #v(26pt)
      #image("assets/nastaliq-broken.svg", width: 100%, height: 1.7in, fit: "contain", alt: "The word nastaliq as isolated glyphs on a flat baseline.")
    ],
    [
      #eyebrow[with HarfBuzz]
      #v(6pt)
      #align(center, image("assets/nastaliq.svg", height: 2.45in, alt: "The same word joined and positioned in the diagonal Nastaliq style."))
    ],
  )
  #v(8pt)
  #caption[Nastaliq · colours identify glyph clusters]
  #source[Original figures: #link(article)[TUGboat article], Fig. 1 · IranNastaliq by Hossein Zahedi · colours identify glyph clusters.]
]

// Actual font output: six characters become five glyphs in this font.
// The input colours correspond to output glyphs, not HarfBuzz cluster indices.
#slide(section: [03 / from Unicode to glyphs])[Hindi: six characters, five glyphs][
  #eyebrow[encoding order]
  #v(14pt)
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), gutter: 12pt,
    ..(
      ("U+0939", "HA", "ha"),
      ("U+093F", "VOWEL SIGN I", "i"),
      ("U+0928", "NA", "na"),
      ("U+094D", "VIRAMA", "virama"),
      ("U+0926", "DA", "da"),
      ("U+0940", "VOWEL SIGN II", "ii"),
    ).map(item => block(
      width: 100%, height: 94pt, inset: 8pt, fill: pale,
      stroke: 0.5pt + rule, radius: 4pt,
      {
        set text(size: 12pt)
        set par(leading: 0pt, spacing: 0pt)
        align(center)[
          #text(font: "Roboto Mono", size: 13pt, item.at(0))
          #v(6pt)
          #image("assets/indic-input-" + item.at(2) + ".svg", height: 0.42in)
          #v(6pt)
          #text(size: 12pt, item.at(1))
        ]
      },
    )),
  )
  #v(22pt)
  #align(center, image("assets/indic-hindi.svg", height: 1.35in, alt: "Hindi in Devanagari, shaped with HarfBuzz: a red i-sign before orange HA, a gold NA half-form, green DA, and a blue long-i sign. These colours match the input characters above."))
  #v(16pt)
  #takeaway[The i-sign moves before HA; NA + VIRAMA form a half-form.]
  #v(14pt)
  #caption[Colours link characters to glyphs · dotted circles show isolated marks]
  #source[#link("https://learn.microsoft.com/en-us/typography/script-development/devanagari")[Microsoft: Devanagari shaping], half-forms and reordering · actual HarfBuzz output with --stroke= --rainbow; input colours match output glyphs.]
]

// The 2014 account: disagreements led to corpus-based compatibility testing.
#slide(section: [03 / from Unicode to glyphs])[what does “correct” look like?][
  #text(size: 24pt)[Indic shaping, \~2010: implementations disagreed, and the specification left gaps.]
  #v(24pt)
  #text(size: 24pt)[Roozbeh Pournader and I built a text corpus from Wikipedia to test against.]
  #v(28pt)
  #grid(
    columns: (1.22fr, 32pt, 1fr, 32pt, 1fr), gutter: 10pt,
    align: (column, row) => if column == 1 or column == 3 { horizon } else { top },
    card([compare], [Shape corpus and font\ with two~implementations.], height: 1.8in), arrow,
    card([inspect], [Start with differences in the most frequent words.], height: 1.8in), arrow,
    card([refine], [Adjust the rules and repeat.], height: 1.8in),
  )
  #v(0pt)
  #image("assets/shaping-return-arrow.svg", width: 100%, height: 0.5in, alt: "A red return arrow from refine back to compare, closing the loop.")
  #v(14pt)
  #takeaway[Correctness required comparison, inspection, and judgment.]
  #source[#link(indic-study)[Building the Indic Shaper], Behdad Esfahbod, October 2014 · corpus assembled with Roozbeh Pournader.]
]

// The mid-2015 milestone here is HarfBuzz's implementation and 1.0 release.
// Microsoft's public introduction predates that release (February 2015).
#slide(section: [03 / from Unicode to glyphs])[from siloed to unified text shaping][
  #v(8pt)
  #grid(
    columns: (1.15fr, 0.85fr), gutter: 28pt,
    card([2000s / script-specific shapers], [
      #grid(
        columns: (1fr, 1fr, 1fr, 1fr), gutter: 6pt,
        ..(
          ("Devanagari", "देवनागरी"),
          ("Bengali", "বাংলা"),
          ("Gurmukhi", "ਗੁਰਮੁਖੀ"),
          ("Gujarati", "ગુજરાતી"),
          ("Oriya", "ଓଡ଼ିଆ"),
          ("Tamil", "தமிழ்"),
          ("Telugu", "తెలుగు"),
          ("Kannada", "ಕನ್ನಡ"),
          ("Malayalam", "മലയാളം"),
          ("Sinhala", "සිංහල"),
          ("Khmer", "ខ្មែរ"),
          ("Myanmar", "မြန်မာ"),
        ).map(((script, name)) => block(
          width: 100%, height: 50pt, inset: 3pt, fill: white, stroke: 0.6pt + rule, radius: 3pt,
          [
            #block(width: 100%, height: 31pt, align(center + horizon, text(font: "Noto Sans " + script, size: 17.5pt, weight: "regular", top-edge: "bounds", bottom-edge: "bounds", name)))
            #place(bottom + center, dy: -5pt, text(font: "PT Sans", size: 8.5pt, fill: muted, if script == "Oriya" { "Odia" } else { script }))
          ],
        )),
      )
      #v(12pt)
      #align(center)[Each had its own shaper.]
    ], height: 4.2in),
    card([2015 / one shared shaper], [
      #align(center, image("assets/one-ring-display.jpg", height: 162pt, alt: "A rendering of the One Ring, its gold band inscribed with Tengwar, representing one shared shaping model facing twelve script-specific models."))
      #v(4pt)
      #align(center, text(size: 17.5pt, weight: "regular")[Universal Shaping Engine])
      #v(8pt)
      #align(center, text(size: 14pt)[Designed by Microsoft.\ Shipped in HarfBuzz, July 2015.])
      #v(4pt)
      #align(center, text(size: 8pt, fill: muted)[Peter J. Yost · #link("https://commons.wikimedia.org/wiki/File:One_Ring_Blender_Render.png")[Wikimedia Commons] · #link("https://creativecommons.org/licenses/by-sa/4.0/")[CC BY-SA 4.0]])
    ], height: 4.2in),
  )
  #v(14pt)
  #takeaway[Writing a new shaper in code for every new script was not sustainable.]
  #source[#link(indic-study)[Building the Indic Shaper] · #link("https://blogs.windows.com/windowsexperience/2015/02/23/windows-shapes-the-worlds-languages/")[Microsoft: Windows shapes the world’s languages] (2015) · #link(personal-story)[Behdad’s Story], USE and HarfBuzz 1.0 · #link(article)[TUGboat article], adoption.]
]

// USE generalizes the category-and-grammar approach across complex scripts.
// This is an overview: actual processing interleaves substitutions and
// reordering. Classification includes additions and overrides to Unicode data.
// The cluster model describes typography, rather than spelling or language
// grammar. The font continues to supply script-specific visual behaviour.
#slide(section: [03 / from Unicode to glyphs])[the Universal Shaping Engine][
  #text(size: 24pt)[\~100 scripts can be shaped with USE in HarfBuzz as of Unicode 18.]
  #v(24pt)
  #grid(
    columns: (1fr, 32pt, 1fr, 32pt, 1fr), align: horizon, gutter: 10pt,
    stage([classify characters], [Unicode properties give roles and positions]), arrow,
    stage([form clusters], [a shared cluster grammar]), arrow,
    stage([shape glyphs], [font features, reordering, and positioning]),
  )
  #v(14pt)
  #block(width: 100%, inset: 12pt, stroke: 0.5pt + rule, radius: 8pt)[
  #grid(
    columns: (1fr, 1fr, 1fr), column-gutter: 22pt, row-gutter: 8pt,
    ..(
      ("hanifi-rohingya", "Hanifi Rohingya"),
      ("kawi", "Kawi"),
      ("javanese", "Javanese"),
    ).map(((slug, label)) => [
      #move(dy: if slug == "hanifi-rohingya" { -10pt } else { 0pt }, image("assets/use-" + slug + ".svg", width: 100%, height: 1.3in, fit: "contain", alt: "A word in " + str(label) + ", shaped with HarfBuzz’s Universal Shaping Engine."))
      #v(8pt)
      #caption[#label]
    ]),
  )
  ]
  #v(14pt)
  #takeaway[Support for another script can often be added through data and fonts.]
  #source[#link(use)[Microsoft: Universal Shaping Engine], classification, cluster model, reordering, and OpenType features · #link("https://github.com/harfbuzz/harfbuzz/blob/main/src/gen-use-table.py")[HarfBuzz USE category generation].]
]

// A shared open-source shaper matters beyond a single application.
#slide(section: [03 / from Unicode to glyphs])[who uses HarfBuzz?][
  #let user-logo(slug, name, extension: "svg") = grid(
    columns: (17pt, 1fr), column-gutter: 7pt, align: left + horizon,
    image("assets/logo-" + slug + "." + extension, width: 17pt, height: 17pt, fit: "contain", alt: name + " logo"),
    text(size: 15pt, name),
  )
  #let user-wordmark(slug, name) = block(height: 20pt)[
    #image("assets/logo-" + slug + ".svg", height: 20pt, alt: name + " logo")
  ]
  #let user-list(..users) = stack(dir: ttb, spacing: 12pt, ..users.pos())
  #let users-card(title, body, height: auto) = block(
    width: 100%, height: height, inset: 12pt, fill: pale,
    stroke: 0.5pt + rule, radius: 5pt,
  )[
    #text(font: "Playfair Display", size: 20pt, weight: "bold", fill: accent, title)
    #v(13pt)
    #body
  ]
  #takeaway[Shared infrastructure for billions of readers.]
  #v(25pt)
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr, 3.4in * 770 / 978), gutter: 10pt,
    users-card([browsers], [
      #user-list(
        user-logo("googlechrome", "Chrome"),
        user-logo("firefox", "Firefox"),
        user-logo("microsoftedge", "Microsoft Edge"),
        user-logo("opera", "Opera"),
      )
      #v(12pt)
      #text(size: 17pt)[…]
    ], height: 3.4in),
    users-card([platforms], [
      #user-list(
        user-logo("android", "Android"),
        user-logo("linux", "Linux desktops"),
        user-logo("googlechrome", "ChromeOS"),
      )
      #v(12pt)
      #text(size: 17pt)[…]
    ], height: 3.4in),
    users-card([applications], [
      #user-list(
        user-logo("libreoffice", "LibreOffice"),
        user-logo("adobe", "Adobe"),
        user-logo("figma", "Figma"),
        user-logo("canva", "Canva", extension: "png"),
      )
      #v(12pt)
      #text(size: 14pt)[XeTeX · LuaHBTeX]
      #v(12pt)
      #text(size: 17pt)[…]
    ], height: 3.4in),
    users-card([devices], [
      #user-list(
        user-wordmark("kindle", "Amazon Kindle"),
        user-logo("playstation", "PlayStation"),
      )
      #v(14pt)
      #text(size: 15pt)[smart TVs\ smart watches\ car displays\ …]
    ], height: 3.4in),
    image("assets/harfbuzz-dependency.png", height: 3.4in, alt: "An adaptation of xkcd’s Dependency comic: modern internationalization and localization infrastructure rests on a small support labelled HarfBuzz."),
  )
  #v(2pt)
  #align(right, block(width: 3.4in * 770 / 978)[
    #align(center, text(size: 8pt, fill: muted)[Based on #link("https://xkcd.com/2347/")[xkcd 2347] · Randall Munroe])
  ])
  #source[#link(anniversary)[HarfBuzz at 20], adoption slides · #link(article)[TUGboat article], §2.4 · original brand artwork; sources and credits in image-credits.txt.]
]

// Historical medial-yeh bug, reconstructed using join controls in Noto.
// The wrong glyph is isolated; its neighbours retain their correct forms.
#slide(section: [03 / from Unicode to glyphs])[being able to fix our own text][
  #grid(
    columns: (1fr, 1fr), gutter: 35pt,
    [
      #eyebrow[Windows, \~2000 · broken]
      #v(14pt)
      #align(center, image("assets/persian-rainbow-broken.svg", height: 2.0in, alt: "The Persian word rangin-kaman, rainbow, reconstructed with an isolated Persian yeh incorrectly used in the middle of the word. The surrounding letters retain their joined forms."))
    ],
    [
      #eyebrow[Persian yeh · correct]
      #v(14pt)
      #align(center, image("assets/persian-rainbow-correct.svg", height: 2.0in, alt: "The same word, rangin-kaman, correctly shaped with the medial form of Persian yeh."))
    ],
  )
  #v(8pt)
  #caption[“Rainbow” · reconstruction in Noto Naskh Arabic]
  #v(14pt)
  #grid(
    columns: (1fr, 1fr), gutter: 35pt,
    text(size: 21pt)[In 2000, we could see it. We couldn’t fix it.],
    text(size: 21pt)[So we built HarfBuzz.],
  )
  #v(24pt)
  #align(center, text(size: 24pt)[In 2020, Microsoft Edge adopted HarfBuzz.])
  #v(26pt)
  #takeaway[Work that began with our own language became shared infrastructure.]
  #source[#link(personal-story)[Behdad’s Story] (2019) · #link("https://unicode.org/mail-arch/unicode-ml/Archives-Old/UML019/0797.html")[Roozbeh’s 1999 bug report] · isolated-for-medial substitution confirmed by Behdad · #link("https://blogs.windows.com/msedgedev/2020/01/15/upgrading-new-microsoft-edge-79-chromium/")[Microsoft: Chromium Edge launch, 15 January 2020].]
]

#{
  pagebreak(weak: true)
  place(top + right, dx: 0.57in, dy: -0.42in,
    box(width: 6.7in, height: 6.4in, radius: (top-right: 8pt, bottom-left: 8pt, rest: 0pt), clip: true)[
      #place(top + right, image("assets/motorbike-road-display.jpg", width: 8.5311in, height: 6.4in, fit: "cover", alt: "A view from a motorbike along a leafy road, with an oncoming bike, a red helmet, and Behdad reflected in the rear-view mirror. A wide crop retains the right edge and most of the road."))
    ])
  v(1fr)
  block(width: 5.4in)[
    #text(font: "Playfair Display", size: 92pt, fill: accent)[04]
    #v(20pt)
    #text(font: "Anton", size: 56pt, fill: ink)[from glyphs\ to users]
    #v(22pt)
    #text(size: 25pt, fill: muted)[fonts, keyboards, and getting support to readers]
  ]
  v(1fr)
}

// HarfBuzz in the wider text stack; implementation overlaps and feeds back.
#slide(section: [04 / from glyphs to users])[how does a script become usable?][
  #let recap-stage(title, detail, picture, alt) = block(width: 100%, height: 1.55in, inset: 12pt, fill: pale, stroke: 0.5pt + rule, radius: 5pt)[
    #grid(columns: (1fr, 1.2in), gutter: 12pt, align: horizon,
      [
        #text(font: "Playfair Display", size: 23pt, weight: "bold", fill: accent, title)
        #v(8pt)
        #text(size: 17pt, detail)
      ],
      image(picture, width: 100%, height: 1.15in, fit: "contain", alt: alt),
    )
  ]
  #let recap-card(title, detail, picture, alt) = block(width: 100%, height: 2.5in, inset: 12pt, fill: pale, stroke: 0.5pt + rule, radius: 5pt)[
    #text(font: "Playfair Display", size: 23pt, weight: "bold", fill: accent, title)
    #v(8pt)
    #block(width: 100%, height: 1.05in, align(center + horizon, image(picture, width: if title == [fonts] { 80% } else { 100% }, height: if title == [input] { 0.85in } else if title == [shaper] { 1.2in } else { 1.05in }, fit: "contain", alt: alt)))
    #v(8pt)
    #text(size: 17pt, detail)
  ]
  #grid(
    columns: (1fr, 32pt, 1fr), align: horizon, gutter: 12pt,
    recap-stage([people and evidence], [communities, scholars, manuscripts], "assets/rohingya-primer-detail-thumbnail.png", "The handwritten Hanifi Rohingya primer shown in the Unicode section."), arrow,
    recap-stage([Unicode], [repertoire, properties, review], "assets/rohingya-chart-thumbnail.png", "The Hanifi Rohingya character chart shown earlier."),
  )
  #v(12pt)
  #grid(
    columns: (1fr, 1fr, 1fr), gutter: 18pt,
    recap-card([shaper], [choose and position glyphs], "assets/nastaliq-recap.svg", "The coloured Nastaliq shaping specimen shown earlier."),
    recap-card([fonts], [letterforms and typographic rules], "assets/noto-cree-tile.svg", "The Plains Cree specimen tile from the Noto script grid."),
    recap-card([input], [how people enter the text], "assets/adlam-keyboard.svg", "A preview of the Adlam keyboard layout."),
  )
  #v(10pt)
  #text(size: 20pt, fill: accent)[↻ Real text, font development, and shaping tests also feed back into Unicode.]
  #source[#link(closing-circle)[Closing the Circle] (2014) · #link(support)[CLDR language support levels].]
]

// Original outlined specimens: living languages and historic scripts in Noto.
#slide(section: [04 / Noto fonts])[someone has to make the fonts][
  #grid(
    columns: (1fr, 1fr), gutter: 35pt, align: horizon,
    [
      #text(font: "Playfair Display", size: 60pt, fill: accent)[Noto fonts]
      #v(7pt)
      #text(size: 21pt)[A coordinated font project spanning the world’s writing systems.]
      #v(14pt)
      #text(size: 22pt)[Developed by Google for Android and other platforms.]
      #v(14pt)
      #text(size: 21pt)[Apple and Microsoft also ship parts of the collection.]
    ],
    [
      #image("assets/noto-script-collage.svg", width: 100%, height: 3.1in, fit: "contain", alt: "Noto specimens: a Plains Cree excerpt from a Treaty 6 land acknowledgement, Cherokee, Santali in Ol Chiki, Fula in Adlam, Tamazight in Tifinagh, Tibetan, Amharic in Ethiopic, plus cuneiform and Egyptian hieroglyph sign samples.")
      #v(10pt)
      #caption[Living languages and historic scripts · all Noto]
    ],
  )
  #v(14pt)
  #text(size: 22pt)[The name comes from “no tofu” #box[#for i in range(4) {
    if i > 0 { h(0.18em) }
    tofu-box()
  }]]
  #v(18pt)
  #takeaway[No script left behind.]
  #source[#link("https://fonts.google.com/noto")[Noto at Google Fonts], no-tofu explanation · #link("https://notofonts.github.io/")[Noto font project] · autonyms: Unicode CLDR · Cree excerpt: #link("https://www.theworks.ab.ca/landacknowledgement")[The Works, Treaty 6 land acknowledgement].]
]

#slide(section: [04 / Urdu typography])[handwritten until 1981][
  #grid(
    columns: (1fr, 1fr), gutter: 18pt,
    box(width: 100%, height: 4.2in, clip: true)[
      #place(top + left, image("assets/jang-1947-contrast-display.jpg", width: 100%, height: 8.05in, fit: "cover", alt: "The masthead, handwritten headline, and upper news columns of Daily Jang, 14 October 1947, with contrast enhanced for projection."))
    ],
    box(width: 100%, height: 4.2in, clip: true)[
      #place(top + left, dy: -0.30in, image("assets/jang-2026-display.jpg", width: 100%, height: 10.56in, fit: "cover", alt: "Large typeset Nastaliq headlines and news columns of Daily Jang, 30 November 2026, with the top advertising strip omitted."))
    ],
  )
  #v(2pt)
  #grid(
    columns: (1fr, 1fr), gutter: 18pt,
    align(center, text(size: 18pt, top-edge: "ascender", bottom-edge: "descender")[handwritten · 14 October 1947]),
    align(center, text(size: 18pt, top-edge: "ascender", bottom-edge: "descender")[typeset · 30 November 2026]),
  )
  #v(4pt)
  #align(center, text(size: 9pt, fill: muted)[Daily Jang · 1947: #link("https://commons.wikimedia.org/wiki/File:First_jang.jpg")[Wikimedia Commons], #link("https://creativecommons.org/licenses/by-sa/4.0/")[CC BY-SA 4.0] · 2026: #link("https://e.jang.com.pk/")[Jang e-paper]])
]

// The Nastaliq specimen is deliberately set in Noto's Urdu font: this is the
// typeface being discussed. General Persian calligraphy uses IranNastaliq.
// Do not describe Naskh as incorrect for every language or every use.
#slide(section: [04 / Noto fonts])[Urdu needs its familiar voice][
  #grid(
    columns: (1fr, 1fr), gutter: 30pt,
    block(width: 100%, inset: 14pt, fill: pale, radius: 8pt)[
      #eyebrow[Naskh]
      #v(12pt)
      #block(width: 100%, height: 1.8in, align(center + horizon, text(font: "Noto Naskh Arabic", size: 64pt, dir: rtl, lang: "ur", top-edge: "bounds", bottom-edge: "bounds")[اردو نستعلیق]))
    ],
    block(width: 100%, inset: 14pt, fill: pale, radius: 8pt)[
      #eyebrow[Nastaliq]
      #v(12pt)
      #block(width: 100%, height: 1.8in, move(dx: 64pt, dy: 32pt, align(center + horizon, text(font: "Noto Nastaliq Urdu", size: 64pt, dir: rtl, lang: "ur", top-edge: "bounds", bottom-edge: "bounds")[اردو نستعلیق])))
    ],
  )
  #caption[The same Unicode text, in two Noto typefaces · “Urdu Nastaliq”]
  #v(21pt)
  #text(size: 23pt)[Readers asked for Nastaliq. Google and Monotype built an open font; Apple shipped it in OS X public betas in 2015, before Google’s own Android.]
  #v(20pt)
  #takeaway[Character coverage alone does not preserve a writing tradition.]
  #source[#link(eteraz)[Ali Eteraz, The Death of the Urdu Script] (2013) · #link(azeemi)[Mudassir Azeemi’s open letter] (2014) · #link(borders)[Fonts without Borders], pp. 40–50 (2015).]
]

// Real Windows Adlam assignments, redrawn as a legible keycap illustration.
#slide(section: [04 / input])[people need a way to type][
  #align(center, image("assets/adlam-keyboard.svg", width: 95%, alt: "A keyboard-layout illustration of Microsoft's unshifted Adlam layout: Adlam letters, digits, and punctuation on staggered rows of keycaps, alongside Tab, Caps Lock, Shift, Enter, and a spacebar."))
  #v(10pt)
  #caption[ADLaM keyboard · Windows layout\ Script created c. 1989 in Guinea by brothers Ibrahima and Abdoulaye Barry, aged 14 and 10]
  #v(22pt)
  #takeaway[Design keyboards with the people who will use them.]
  #source[#link("https://learn.microsoft.com/en-us/globalization/keyboards/kbdadlm")[Microsoft: Adlam keyboard, KLID 00140C00] · #link(keyboards)[CLDR keyboard intake and distribution].]
]

// This diagram describes built-in support. Users can also install fonts
// and third-party input methods separately.
#slide(section: [04 / distribution])[the parts have to reach users][
  #let delivery-specimen(body) = block(width: 100%, height: 1.35in, align(center + horizon, body))
  #grid(
    columns: (1fr, 1fr), gutter: 28pt,
    card([the operating-system route], [
      #delivery-specimen(text(size: 40pt)[#for group in range(2) {
        if group > 0 { h(0.5em) }
        for i in range(5) {
          if i > 0 { h(0.18em) }
          tofu-box()
        }
      }])
      #v(8pt)
      #align(center, text(size: 22pt, weight: "bold")[Typically years.])
      #v(14pt)
      #align(center, text(size: 18pt)[Waits for a system font and a device update.])
    ], height: 3.8in),
    card([the browser route], [
      #delivery-specimen[
        #set text(font: "Noto Sans Adlam", size: 40pt, weight: "regular", dir: rtl, lang: "ff", top-edge: "bounds", bottom-edge: "bounds")
        #set align(center)
        𞤀𞤣𞤤𞤢𞤥 𞤆𞤵𞤤𞤢𞤪
        #place(bottom + center, dy: -2pt, text(font: "PT Sans", size: 11pt, fill: muted, dir: ltr, lang: "en")[Adlam Pular · the script’s name])
      ]
      #v(8pt)
      #align(center, text(size: 22pt, weight: "bold")[Typically months.])
      #v(14pt)
      #align(center, text(size: 18pt)[A browser update and a webfont.])
    ], height: 3.8in),
  )
  #v(28pt)
  #takeaway[The web can get there sooner.]
  #source[#link(support)[CLDR language support levels] · #link(webfonts)[MDN: Web fonts] · #link(anniversary)[HarfBuzz at 20], browser adoption and distribution.]
]

// Closing challenge requested by Behdad. This is an assessment of automated
// typography, not a claim that computers cannot display or manually recreate
// these pages. Discuss the printed letterforms, spacing, and justification;
// the Gutenberg page's coloured decoration was added by hand after printing.
// Do not call Gutenberg the inventor of printing worldwide.
#slide(section: [closing / a typographic benchmark])[we still haven’t caught up][
  #grid(
    columns: (1fr, 1fr), gutter: 18pt,
    [
      #grid(
        columns: (auto, 1fr), gutter: 12pt, align: horizon,
        image("assets/gutenberg-page-thumbnail.jpg", height: 0.45in, alt: "The complete Gutenberg Bible page from which the enlarged text detail is taken."),
        [
          #text(font: "Playfair Display", size: 20pt, fill: accent)[Gutenberg Bible]
          #v(4pt)
          #caption(centered: false)[Mainz, c. 1455 · movable metal type]
        ],
      )
      #v(10pt)
      #image("assets/gutenberg-type-detail-display.jpg", width: 100%, alt: "An enlarged, unaltered detail of a Gutenberg Bible column, showing complete lines of textura type, ligatures, abbreviation signs, and the spacing of a justified column.")
    ],
    [
      #grid(
        columns: (auto, 1fr), gutter: 12pt, align: horizon,
        image("assets/hafez-page-thumbnail.jpg", height: 0.45in, alt: "The complete opening page of Hafez’s Divan, copied by Mirza Ali Naqi Shirazi in 1317 AH (1899–1900 CE) and held at the Malek Library and Museum, Tehran."),
        [
          #text(font: "Playfair Display", size: 20pt, fill: accent)[Hafez’s _Divan_]
          #v(4pt)
          #caption(centered: false)[Mirza Ali Naqi Shirazi · 1899–1900]
        ],
      )
      #v(10pt)
      #image("assets/hafez-calligraphy-detail-display.jpg", width: 100%, alt: "An enlarged, unaltered detail of the manuscript's first four couplets, showing the diagonal rhythm, changing joins, and spacing of Persian calligraphy.")
    ],
  )
  #v(9pt)
  #grid(
    columns: (1fr, 1fr), gutter: 18pt,
    align(center, text(size: 14pt, fill: muted)[Variants, ligatures, and even spacing.]),
    align(center, text(size: 14pt, fill: muted)[Joins and spacing respond to the words.]),
  )
  #v(18pt)
  #takeaway[A standard our automated typography still hasn’t reached.]
  #source[Unaltered details: #link(gutenberg-image)[Gutenberg page] · #link(hafez-manuscript)[Hafez manuscript] (both public domain) · #link(gutenberg-type)[Columbia: type and variants].]
]

// Same human pattern as the print-shop story: a specific need becomes a
// lifetime of shared tools. Photo order follows the original article.
// Maintenance roles and biographies are described in the dated 2024 account.
#slide(section: [closing / the people behind the tools])[unsung heroes][
  #grid(
    columns: (1fr, 1fr, 1fr), gutter: 18pt,
    ..(
      ("Khaled Hosny", "khaled-hosny", [*HarfBuzz* · text → glyphs], [Radiology → a good Arabic Naskh font.]),
      ("Werner Lemberg", "werner-lemberg", [*FreeType* · outlines → pixels], [Music → Chinese characters for a paper on the _shēng_.]),
      ("Cosimo Lupo", "cosimo-lupo", [*FontTools* · build/edit fonts], [Anthropology → a favourite Garamond for a dissertation.]),
    ).map(person => block(
      width: 100%, height: 4.0in, inset: 14pt,
      fill: pale, stroke: none, radius: 8pt,
    )[
      #align(center, text(size: 18pt, fill: muted, person.at(0)))
      #v(10pt)
      #align(center, photo("assets/" + person.at(1) + "-display.jpg", height: 1.8in, all-corners: true, alt: person.at(0) + ", portrait from State of Text Rendering 2024."))
      #v(12pt)
      #text(size: 18pt, person.at(2))
      #v(18pt)
      #text(size: 17pt, person.at(3))
    ]),
  )
  #v(28pt)
  #align(center)[#takeaway[A personal need can become infrastructure for everyone.]]
  #source[Portraits and stories: #link(text2024)[State of Text Rendering 2024], “Maintenance” (CC BY-SA 4.0).]
]

// Follow shared tools and their maintainers with Knuth’s lifelong project.
#slide(section: [closing / a lifelong project])[as for Don Knuth, he’s still writing those books][
  #align(center, grid(
    columns: (5.7in, 3.55in), gutter: 36pt,
    [
      #align(center, photo("assets/knuth-1965-display.jpg", height: 4.4in, all-corners: true))
      #v(10pt)
      #caption[1965 · Caltech’s _The Big T_]
    ],
    [
      #align(center, photo("assets/knuth-2021-display.jpg", height: 4.4in, all-corners: true))
      #v(10pt)
      #caption[2021 · photo: Sunny Scott]
    ],
  ))
  #source[#link("https://commons.wikimedia.org/wiki/File:Donald_Knuth_1965.png")[The Big T, 1965] · #link("https://www-cs.stanford.edu/~knuth/graphics.html")[Knuth’s downloadable graphics: Sunny Scott portrait, 21 June 2021].]
]

// Open discussion with a big Q, then offer questions for the audience.
#{
  set page(footer: none)
  slide([discussion], [
    #place(top + right, dx: 0.57in, dy: -0.42in,
      photo("assets/childhood-seaside.jpg", top-right: 8pt, width: 8.1in, height: 6.0in, fit: "cover", alt: "Two children in red winter suits facing the sea, in a family album photograph."))
    #v(1fr)
    #block(width: 4in)[#move(dx: 0.55in, align(center, text(font: "Playfair Display", size: 230pt, fill: accent)[Q]))]
    #v(1fr)
  ])
}

// Invite the audience to connect the talk to their own needs and expertise.
#{
  set page(footer: running-footer(homepage: true, credit: [typeset by #link("https://openai.com/codex/")[Codex] in #link("https://typst.app/")[Typst]]))
  slide([questions for you], [
    #align(right)[
      #text(font: "Playfair Display", size: 24pt, fill: muted)[listen to the butterfly #box(baseline: 15%, image("assets/emoji-butterfly.svg", height: 0.85em, alt: "🦋")), don’t listen to me #box(baseline: 15%, image("assets/emoji-rainbow.svg", height: 0.85em, alt: "🌈"))]
      #v(6pt)
      #text(size: 14pt, fill: muted)[— Leonard Cohen]
    ]
    #v(16pt)
    #grid(
      columns: (20pt, 1fr), column-gutter: 12pt, row-gutter: 36pt,
      ..(
        [Can your parents use their phones in their preferred language?\ Your grandparents? Can they talk to an AI assistant in it?],
        [What’s your personal itch, and could your expertise scratch it?],
        [What parts of digital text do you wish worked differently?],
        [What would bring you joy to work on?],
      ).enumerate().map(((i, question)) => (
        pad(top: 7pt, text(size: 18pt, fill: muted)[#(i + 1).]),
        text(size: 27pt, question),
      )).flatten(),
    )
    #place(bottom + right, dy: 0in, link("https://behdad.org/doc/from-paper-to-screen", image("assets/slides-qr.svg", width: 2.1in, alt: "QR code linking to behdad.org/doc/from-paper-to-screen, with the HarfBuzz logo at its centre.")))
  ])
}

// Optional backmatter after discussion: shaping details and font experiments.
#{
  pagebreak(weak: true)
  place(top + right, dx: 0.57in, dy: -0.42in,
    box(width: 6.4in, height: 6.4in, radius: (top-right: 8pt, bottom-left: 8pt, rest: 0pt), clip: true)[
      #place(top + left, dx: -3.7689in, dy: -4.5511in,
        image("assets/magnifying-glass-portrait-display.jpg", width: 13.5396in, height: 17.9769in, fit: "cover", alt: "A close crop around a gold-rimmed magnifying glass held in front of an eye."))
    ])
  v(1fr)
  block(width: 5.4in)[
    #text(font: "Playfair Display", size: 92pt, fill: accent)[A]
    #v(20pt)
    #text(font: "Anton", size: 56pt, fill: ink)[a closer look]
    #v(22pt)
    #text(size: 25pt, fill: muted)[optional backmatter · shaping details and font experiments]
  ]
  v(1fr)
}
// Indic study — An actual excerpt, extracted from the local source file.
// Current grammar, not a 2014 snapshot. Supporting definitions are omitted.
// Explain the reusable categories; there is no need to walk every production.
#slide(section: [appendix / shaping details])[a grammar for Indic clusters][
  #text(size: 22pt)[Unicode properties classify characters; a compiler turns the rules into a state machine.]
  #v(17pt)
  #block(width: 100%, inset: 18pt, fill: pale, stroke: 0.5pt + rule, radius: 5pt)[
    #show raw: set text(font: "Roboto Mono", size: 18pt)
    #set par(leading: 0.3em)
    #raw(read("assets/indic-grammar-excerpt.rl"), block: true, tab-size: 4)
  ]
  #v(25pt)
  #takeaway[Script knowledge becomes executable rules.]
  #v(16pt)
  #caption[C / Ra: consonants · H: halant · |: choice · supporting rules omitted]
  #source[#link(indic-grammar)[hb-ot-shaper-indic-machine.rl], current source excerpt; supporting rules omitted · #link(indic-study)[2014 design account].]
]

// Microsoft’s maximal standard-cluster scheme, reproduced unchanged.
#slide(section: [appendix / shaping details])[a shared model for clusters][
  #grid(
    columns: (1.5fr, 1fr), gutter: 32pt, align: horizon,
    [
      #align(center, image("assets/use-cluster.png", height: 4.0in, alt: "Microsoft’s maximal USE standard-cluster scheme, with the base letter at the center and optional or repeated components above, below, before, and after it."))
      #v(8pt)
      #caption[USE cluster scheme · Microsoft Typography]
    ],
    [
      #text(size: 24pt)[A base letter, with room around it.]
      #v(24pt)
      #text(size: 22pt)[Other classes describe components above, below, before, or after the base.]
      #v(22pt)
      #text(size: 22pt)[Components can be optional or repeated.]
      #v(22pt)
      #text(size: 21pt, fill: muted)[The diagram maps the possible parts of a cluster.]
    ],
  )
  #source[#link(use)[Microsoft Typography: USE], cluster validation and maximal standard-cluster scheme.]
]

// HarfBuzz exposes outlines and paint operations; a graphics backend still
// performs the final rendering. FontTools supplies the production side.
#slide(section: [appendix / experimentation])[HarfBuzz is a place to try ideas][
  #text(size: 27pt)[What can a font format let a designer express?]
  #v(24pt)
  #grid(
    columns: (1fr, 1fr, 1fr), gutter: 20pt,
    card([shape], [Choose and position glyphs for the text.], height: 1.85in),
    card([draw], [Read the geometry of a glyph’s outlines.], height: 1.85in),
    card([paint], [Expose colour layers, transforms, and gradients.], height: 1.85in),
  )
  #v(22pt)
  #text(size: 22pt)[FontTools can build an experimental font. HarfBuzz can make it usable in a working prototype.]
  #source[#link(text2024)[State of Text Rendering 2024], Boring Expansion · #link(article)[TUGboat article], draw and paint APIs.]
]

// Noordzij's conceptual design space predates OpenType variable fonts.
// Image: Just van Rossum's perspective drawing, credited by TypeMedia.
#slide(section: [appendix / variable fonts])[one font, a design space][
  #grid(
    columns: (1.05fr, 1fr), gutter: 38pt, align: horizon,
    [
      #align(center, image("assets/noordzij-cube-display.png", height: 3.05in, alt: "Gerrit Noordzij’s cube: related lowercase e forms arranged in three dimensions, varying stroke thickness and construction. Perspective drawing by Just van Rossum."))
      #v(8pt)
      #caption[Gerrit Noordzij’s cube\ Drawing: Just van Rossum · via TypeMedia]
    ],
    [
      #text(size: 24pt)[A typeface can be a space of related forms.]
      #v(24pt)
      #text(size: 23pt)[Each direction changes a different aspect of the letter.]
      #v(20pt)
      #text(size: 22pt)[Here: thick strokes, thin strokes, and construction.]
      #v(20pt)
      #text(size: 22pt)[Variable-font axes can also control weight, width, slant, and more.]
    ],
  )
  #v(18pt)
  #takeaway[One font file can hold a continuous space of designs.]
  #source[#link("https://typemedia.org/noordzij/")[TypeMedia: Noordzij cube, drawing by Just van Rossum] · #link("https://letterror.com/research/noordzij-cube/")[Erik van Blokland: building a Noordzij cube] · #link(variations)[OpenType Font Variations overview].]
]

// Color formats have different histories. CBDT/CBLC used embedded bitmaps;
// COLRv0 uses solid-coloured layers; COLRv1 adds gradients and richer painting.
// This specimen is actual COLRv1 font output. HarfBuzz supplies paint operations
// to the rendering backend; this does not make the shaping library a rasterizer.
#slide(section: [appendix / colour fonts])[a glyph can carry its own colours][
  #align(center, image("assets/color-emoji.svg", height: 1.6in, alt: "A butterfly, a woman and man couple with a heart, and a rainbow rendered from a Noto Emoji COLRv1 test font through HarfBuzz’s painting interface."))
  #v(7pt)
  #align(center, caption[Noto Emoji · a COLRv1 font])
  #v(20pt)
  #grid(
    columns: (1fr, 1fr, 1fr), gutter: 20pt,
    card([CBDT / CBLC], [My 2013 bitmap format for Android emoji.], height: 1.5in),
    card([COLRv0], [Vector glyphs arranged as solid-coloured layers.], height: 1.5in),
    card([COLRv1], [Layers plus gradients, transforms, and blending.], height: 1.5in),
  )
  #v(20pt)
  #takeaway[HarfBuzz can expose the glyph’s painting operations to a graphics backend.]
  #source[#link(color-fonts)[OpenType COLR specification] · #link(text2024)[State of Text Rendering 2024], Color fonts · #link(color-specimens)[Google Fonts color-font test builds], Noto Emoji specimen.]
]

// Three features at overview level, standardized in OFF 2026.
#slide(section: [appendix / Boring Expansion])[small format changes, more possibilities][
  #text(size: 24pt)[Boring Expansion: give font designers more room.]
  #v(22pt)
  #grid(
    columns: (1fr, 1fr, 1fr), gutter: 22pt,
    card([beyond 64k glyphs], [More room for large glyph repertoires.], height: 2.15in),
    card([variable components], [Reuse parts at their own variation settings.], height: 2.15in),
    card([avar2], [More expressive design-space construction.], height: 2.15in),
  )
  #v(20pt)
  #text(size: 22pt)[I prototyped these ideas in FontTools and HarfBuzz in 2022.]
  #v(12pt)
  #takeaway[They are now part of the ISO Open Font Format (ISO/IEC 14496-22:2026).]
  #source[#link(boring)[Boring Expansion specifications and motivations] · #link(text2024)[State of Text Rendering 2024], Boring Expansion · #link("https://www.iso.org/standard/14496-22")[ISO/IEC 14496-22:2026].]
]

// Return from the features to the larger mechanism. As with script encoding,
// prototypes, expert review, standardization, and adoption feed one another.
#slide(section: [appendix / experimentation])[a prototype is evidence][
  #grid(
    columns: (1fr, 32pt, 1fr, 32pt, 1fr), align: horizon, gutter: 10pt,
    stage([build a prototype], [FontTools writes it; HarfBuzz reads it]), arrow,
    stage([try real fonts], [designers and users test the result]), arrow,
    stage([refine the standard], [specification and implementation learn together]),
  )
  #v(27pt)
  #text(size: 22pt)[Standards do not happen in a vacuum.]
  #v(14pt)
  #takeaway[A working font gives a proposal something people can examine and improve.]
  #source[#link(boring)[Boring Expansion], prototypes and ISO submissions · #link(text2024)[State of Text Rendering 2024], font-format development and adoption.]
]
