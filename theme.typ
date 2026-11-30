// Typography and palette from https://behdad.org/style.css, 16 November 2026.
// Build with --font-path fonts; the homepage fonts are bundled locally.
#let ink = rgb("333333")
#let paper = rgb("FEF7F7")
#let accent = rgb("C84E4E")
#let link-color = rgb("AD4141")
#let muted = rgb("666666")
#let pale = rgb("F9F2F2")
#let rule = rgb("EAD3D3")

#let running-footer(credit: none, homepage: false) = context {
  set text(size: 10pt, fill: muted)
  line(length: 100%, stroke: 0.6pt + rule)
  v(7pt)
  if homepage {
    grid(columns: (1fr, auto, 1fr, auto), gutter: 20pt,
      [from paper to screen · Behdad Esfahbod],
      align(center, text(size: 14pt)[#link("https://behdad.org/doc/from-paper-to-screen.pdf")[behdad.org/doc/from-paper-to-screen]]),
      align(right, credit), counter(page).display("1"))
  } else if credit == none {
    grid(columns: (1fr, auto), [from paper to screen · Behdad Esfahbod], counter(page).display("1"))
  } else {
    grid(columns: (1fr, auto, auto), gutter: 20pt,
      [from paper to screen · Behdad Esfahbod], credit, counter(page).display("1"))
  }
}

#let deck(body) = {
  set document(
    title: "from paper to screen", author: "Behdad Esfahbod",
    date: datetime(year: 2026, month: 12, day: 1),
    description: "HarfBuzz — Digital Humanities guest lecture",
  )
  set text(font: ("PT Sans", "Noto Naskh Arabic"), size: 24pt, fill: ink, lang: "en")
  set par(leading: 0.45em, spacing: 0.35em)
  set page(
    width: 13.333in, height: 7.5in,
    margin: (x: 0.75in, top: 0.6in, bottom: 0.7in),
    fill: paper,
    background: align(center + horizon, rect(width: 12.97in, height: 7.14in, radius: 8pt, fill: white, stroke: none)),
    footer: running-footer(), footer-descent: 0pt,
  )
  show heading.where(level: 1): it => {
    set text(font: "Anton", size: 37pt, weight: "regular", fill: accent)
    block(above: 0pt, below: 32pt, it.body)
  }
  show link: it => text(fill: link-color, it)
  set list(indent: 0pt, body-indent: 0.8em, spacing: 0.8em)
  body
}

#let eyebrow(body) = text(size: 11pt, weight: "bold", tracking: 1.3pt, fill: link-color, upper(body))

// Preserve the Noto slide's tofu proportions and relative stroke at any size.
#let tofu-box() = box(width: 0.48em, height: 0.7em, stroke: (1em / 22) + ink)

#let cover(title, subtitle: none, persian-title: none, persian-subtitle: none) = {
  pagebreak(weak: true)
  set page(footer: {
    set text(size: 14pt, fill: muted)
    line(length: 100%, stroke: 0.6pt + rule)
    v(10pt)
    grid(columns: (1fr, 1fr, 1fr, 1fr),
      [Behdad Esfahbod],
      align(center, link("https://behdad.org")[behdad.org]),
      align(center)[1 December 2026],
      align(right)[#hide[Behdad]#box(width: 0pt, height: 0pt)[
        #place(bottom + right, dy: -2pt, box(width: 1.4in, text(font: "IranNastaliq", size: 31pt, weight: "regular", dir: rtl, lang: "fa")[بهداد اسفهبد]))
      ]],
    )
  })
  eyebrow[University of Alberta / Digital Humanities / Guest lecture]
  v(0.6in)
  set text(font: "Anton", size: 76pt, weight: "regular", fill: accent)
  set par(leading: 0.2em)
  if persian-title == none {
    title
  } else {
    grid(columns: (1fr, 1fr), gutter: 24pt,
      title,
      move(dy: 10pt, block(width: 100%)[
        #set text(font: "Lalezar", size: 92pt, weight: "regular", dir: rtl, lang: "fa")
        #set par(leading: 0.3em)
        #set align(right)
        #persian-title
      ]),
    )
  }
  v(0.38in)
  if subtitle != none {
    if persian-subtitle == none {
      text(font: "PT Sans", size: 25pt, fill: ink, subtitle)
    } else {
      grid(columns: (1fr, 1fr), column-gutter: 24pt, row-gutter: 12pt, align: bottom,
        ..range(2).map(i => (
          text(font: "PT Sans", size: 25pt, fill: ink, top-edge: "ascender", bottom-edge: "baseline", subtitle.at(i)),
          align(right, text(font: "Noto Naskh Arabic", size: 25pt, weight: "regular", fill: ink, dir: rtl, lang: "fa", top-edge: "ascender", bottom-edge: "baseline", persian-subtitle.at(i))),
        )).flatten(),
      )
    }
  }
}

#let slide(title, body, section: none) = {
  pagebreak(weak: true)
  if section != none { eyebrow(section); v(8pt) }
  heading(level: 1, title)
  body
}

#let section-opening(number, title, tagline, visual: none) = {
  pagebreak(weak: true)
  let introduction = [
    #text(font: "Playfair Display", size: 92pt, fill: accent, number)
    #v(20pt)
    #text(font: "Anton", size: 56pt, fill: ink, title)
    #v(22pt)
    #text(size: 25pt, fill: muted, tagline)
  ]
  v(1fr)
  if visual == none {
    introduction
  } else {
    grid(columns: (0.9fr, 1.3fr), gutter: 34pt, align: horizon,
      introduction, visual)
  }
  v(1fr)
}

// Takeaways share one style throughout the deck.
#let takeaway(body) = block(
  width: 100%, above: 6pt,
  text(font: "PT Sans", size: 22pt, weight: "bold", fill: ink, body),
)
#let caption(body, centered: true) = {
  let label = text(size: 12pt, fill: muted, body)
  if centered { align(center, label) } else { label }
}
// Keep source annotations beside their slides in the editable source.
// References are collected in source-notes.txt.
#let source(body) = none

#let card(title, body, fill: pale, height: auto) = block(
  width: 100%, height: height, inset: 18pt, fill: fill, stroke: 0.5pt + rule, radius: 5pt, breakable: false,
  {
    text(font: "Playfair Display", size: 24pt, weight: "bold", fill: accent, title)
    v(13pt)
    text(size: 21pt, body)
  },
)

// Photographs meet the top/right edge; soften only the interior corner.
#let photo(path, radius: 8pt, top-right: 0pt, all-corners: false, ..args) = box(
  radius: if all-corners { radius } else { (bottom-left: radius, top-right: top-right, rest: 0pt) }, clip: true,
  image(path, ..args),
)

#let plate(body) = block(width: 100%, inset: 10pt, fill: white, stroke: 0.5pt + rule, radius: 3pt, body)
#let arrow = text(size: 30pt, fill: accent)[→]
#let stage(title, detail) = block(width: 100%, inset: 14pt, fill: pale, stroke: 0.5pt + rule, radius: 4pt, breakable: false)[
  #text(size: 23pt, weight: "bold", title)
  #v(8pt)
  #text(size: 17pt, fill: muted, detail)
]
#let reference(url, title, detail) = block(above: 0pt, below: 15pt)[
  #text(size: 20pt, weight: "bold", link(url, title))
  #v(3pt)
  #text(size: 14pt, fill: muted, detail)
]
