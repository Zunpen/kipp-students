// Journal-style template for paper.qmd (PDF output): A4, two columns, Times body,
// sans-serif bold headings, full-width title/INTISARI block, running header and footer.
#let sans = ("Arial", "Liberation Sans")

#let article(
  title: none,
  subtitle: none,
  authors: none,
  keywords: (),
  date: none,
  abstract-title: none,
  abstract: none,
  thanks: none,
  cols: 1,
  lang: "id",
  region: "ID",
  font: none,
  fontsize: 10pt,
  title-size: 1.5em,
  subtitle-size: 1.25em,
  heading-family: none,
  heading-weight: "bold",
  heading-style: "normal",
  heading-color: black,
  heading-line-height: 0.65em,
  mathfont: none,
  codefont: none,
  linestretch: 1,
  sectionnumbering: none,
  linkcolor: none,
  citecolor: none,
  filecolor: none,
  toc: false,
  toc_title: none,
  toc_depth: none,
  toc_indent: 1.5em,
  doc,
) = {
  set document(title: title, keywords: keywords)
  set document(
    author: authors.map(author => content-to-string(author.name)).join(", ", last: " & "),
  ) if authors != none and authors != ()

  set text(lang: lang, region: region, size: fontsize)
  set text(font: (..font, "Liberation Serif", "TeX Gyre Termes")) if font != none
  set par(justify: true, leading: 0.55em, first-line-indent: (amount: 1em, all: false), spacing: 0.65em)
  show raw: set text(font: ("Courier New", "Consolas"), size: 0.9em)

  // Running header and footer
  set page(
    header: none,
    footer: context {
      set text(font: sans, size: 7.5pt, fill: luma(60))
      grid(
        columns: (1fr, auto),
        [Muhammad Rizqi Azhar: DOI Terbuka Belum Tentu Cocok…],
        [Tim 06 · Tema 03 · Desember 2026 · #counter(page).display()],
      )
    },
  )

  // Section headings: "I. PENDAHULUAN" (bold sans caps), "A. LATAR BELAKANG" (bold italic sans caps)
  show heading.where(level: 1): it => {
    set text(font: sans, size: 9pt, weight: "bold")
    block(above: 1.1em, below: 0.6em, upper(it.body))
  }
  show heading.where(level: 2): it => {
    set text(font: sans, size: 9pt, weight: "bold", style: "italic")
    block(above: 0.8em, below: 0.45em, upper(it.body))
  }
  show heading.where(level: 3): it => {
    set text(font: sans, size: 9pt, weight: "bold")
    block(above: 0.7em, below: 0.4em, it.body)
  }

  // Figures: small sans captions; tables carry their own "TABEL I." captions on top
  show figure.caption: it => {
    set text(font: sans, size: 7.5pt)
    if it.kind == table [#it.body] else [*#it.supplement #context it.counter.display(it.numbering).* #it.body]
  }
  show figure.where(kind: table): set figure(numbering: none)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set text(size: 8pt)
  set table(inset: 4pt, stroke: 0.5pt + luma(120))
  show table: set par(justify: false, first-line-indent: 0em)
  show table.cell.where(y: 0): set text(weight: "bold")

  // Lists a bit tighter
  set enum(indent: 0.4em, body-indent: 0.4em)
  set list(indent: 0.4em, body-indent: 0.4em)

  // Title, author block, INTISARI and KATA KUNCI span both columns
  place(top, float: true, scope: "parent", clearance: 5mm, block(width: 100%)[
    #align(center)[
      #set par(justify: false, leading: 0.45em)
      #text(font: sans, size: 17pt, weight: "bold")[#title]
      #v(0.6em)
      #if authors != none and authors != () {
        for a in authors [
          #text(font: sans, size: 9.5pt, weight: "bold")[#a.name] \
          #text(size: 7.5pt)[#a.affiliation] \
        ]
      }
    ]
    #v(0.4em)
    #if abstract != none {
      set par(first-line-indent: 0em)
      [#text(font: sans, size: 9pt, weight: "bold")[INTISARI] — #abstract]
    }
    #if keywords != none and keywords != () {
      v(0.3em)
      set par(first-line-indent: 0em)
      [#text(font: sans, size: 9pt, weight: "bold")[KATA KUNCI] — #emph(keywords.join(", "))]
    }
    #v(0.2em)
    #line(length: 100%, stroke: 0.4pt + luma(150))
  ])

  doc
}
