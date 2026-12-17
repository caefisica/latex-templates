// NotesTeX — Typst port of the NotesTeXV3 margin-notes design.
// Wide right margin for notes/tables/figures, jhep-style numbered
// sections, tcolorbox-style theorem environments, and a fullpage block
// that extends into the margin. Powered by the `marginalia` package.
#import "@preview/marginalia:0.3.1" as marginalia
#import "@preview/marginalia:0.3.1": note, notecounter, notefigure, wideblock
#import "@preview/hydra:0.6.2": hydra

// Margin geometry mirrors NotesTeX.sty: letter paper, note column
// ~20% of paperwidth on the right, 62% text column.
#show: marginalia.setup.with(
  inner: (far: 0.3in, width: 0.55in, sep: 0.09in),
  outer: (far: 0.43in, width: 1.7in, sep: 0.17in),
  top: 0.6in,
  bottom: 1in,
  book: false,
)

// fancynotes header: section left, subsection right, page number in
// the outer margin cell — spanning the full page width.
#set page(
  header: context marginalia.header(
    text(size: 9pt)[
      #emph(smallcaps(hydra(1)))#h(1fr)#emph[#hydra(2)]
    ],
    text(size: 8pt, counter(page).display()),
  ),
)
#set text(size: 10pt, lang: "en")
#set par(justify: true)
#set heading(numbering: "1.1")

// tcolorbox-style theorem environments (left rule + tinted body).
#let thmbox(color, name, body) = block(
  width: 100%,
  fill: color.lighten(88%),
  stroke: (left: 2pt + color),
  inset: (left: 12pt, right: 12pt, y: 8pt),
  below: 10pt,
  above: 10pt,
)[*#name.* #body]

#let definition = thmbox.with(rgb(0, 124, 186), "Definition")   // Cerulean
#let theorem   = thmbox.with(rgb(228, 157, 0), "Theorem")      // Dandelion
#let lemma     = thmbox.with(rgb(200, 0, 0), "Lemma")          // Red bar
#let proof     = thmbox.with(rgb(0, 0, 128), "Proof")          // NavyBlue
#let example   = thmbox.with(rgb(0, 0, 0), "Example")          // Black
#let remark    = thmbox.with(rgb(0, 140, 0), "Remark")         // Green

// Margin helpers mirroring the NotesTeX commands.
#let mn(body)  = note(text-style: (size: 8pt), body)             // \mn — numbered, footnotesize
#let sn(body)  = note(text-style: (size: 8pt), body)             // \sn — numbered, footnotesize
#let marginnote(body) = note(numbering: none, body)              // \marginnote — unnumbered
#let lec(tag, body) = note(                                      // \lec — left margin box
  numbering: none,
  side: "left",
)[#align(center, text(font: "DejaVu Sans", size: 7.5pt)[*#tag* \ #body])]

// The `\part` environment: huge title with a "PART n" box in the
// margin.
#let part-counter = counter("notestex-part")
#let part(title) = {
  pagebreak(weak: true)
  part-counter.step()
  context {
    let n = part-counter.get().first()
    note(numbering: none, alignment: "top")[
      #block(fill: black.lighten(50%), width: 100%, height: 1.6cm, radius: 2pt)[
        #align(center + horizon, text(
          fill: white, size: 22pt, weight: "bold", numbering("I", n),
        ))
      ]
    ]
    heading(level: 1, numbering: none)[#text(size: 26pt, weight: "bold", title)]
  }
}

// -------------------------------------------------------------------
// TITLE PAGE
// -------------------------------------------------------------------
#page(margin: (x: 1.5cm, y: 2cm), header: none)[
  #align(right, image("caefisica.jpg", height: 1.1cm))
  #v(2cm)
  #align(center)[
    #text(size: 28pt, weight: "bold")[NotesTeX] \
    #v(0.4em)
    #text(size: 14pt, style: "italic")[An All-In-One Notes Package For Students]
  ]
  #v(1.5cm)
  #align(center)[
    #text(size: 13pt)[Aditya Dhumuntarao] \
    #v(0.6em)
    #text(size: 9pt)[
      PhD. Student at the University of Minnesota \
      #link("https://adhumunt.github.io/")[Website] \
      #link("https://inspirehep.net/authors/1669979")[Inspire-HEP] \
      #link("https://www.linkedin.com/in/aditya-dhumuntarao-80a0b8112/")[LinkedIn] \
      #link("https://github.com/Adhumunt")[GitHub] \
      #link("mailto:adhumunt@gmail.com")[adhumunt\@gmail.com]
    ]
  ]
]

// -------------------------------------------------------------------
#part[Introduction]

= Required Packages <sec:reqpackages>
#note(numbering: none, alignment: "top", dy: 2.4em)[
  #text(size: 8pt)[
    #table(
      columns: 1,
      stroke: (x, y) => if y == 0 { (bottom: 0.5pt) } else { none },
      [@sec:reqpackages. Required Packages],
    )
  ]
]
For NotesTeX, the following packages are required
#align(center)[
  `marginnote, sidenotes, fancyhdr, titlesec, geometry, and tcolorbox.`
]
The role of each package is discussed in Part 2. Briefly, `marginnote`,
`sidenote`, `titlesec`, and `tcolorbox` are required to create the `part`
environment. `geometry` sets the page width, page height, and margin
width. `fancyhdr` sets the header.

#part[Modifications]

= Features <sec:features>
#note(numbering: none, alignment: "top", dy: 3em)[
  #text(size: 8pt)[
    #table(
      columns: 1,
      stroke: (x, y) => if y == 0 { (bottom: 0.5pt) } else { none },
      [@sec:features. Features],
      [@sec:margins. Margins],
      [@sec:amsthm. `amsthm` Environs.],
      [@sec:part. Part Environment],
      [@sec:fullpage. Fullpage Environment],
    )
  ]
]
NotesTeX inherits `jhep` formatting for sections, subsections, title
page, contents page, and bibliography presets. Significant extensions:

+ Several mathematics and physics packages.
+ Margins and margin environments for tables, figures, and asides.
+ Shortcuts for vector bold math (`mathbb`, `mathfrak`, `mathcal`).
+ `amsthm` environments for theorems, lemmas, proofs, definitions,
  examples, and remarks.
+ Stylized `part` environment.
+ A `fullpage` environment spanning text width and margin.

== Margins <sec:margins>
NotesTeX inherits the margin commands of `sidenote` and `marginnote`,
plus two shortcuts `#mn` and `#sn`, and the two-argument `#lec` for
left-margin notes:

#align(center)[
  #grid(
    columns: 2,
    gutter: 1em,
    [
      `#marginnote` → `#marginnote`\
      `#mn` → `#mn`\
      `#sidenote` → `#sn`\
      `#lec` → `#lec`
    ],
    [
      `[marginalia note]`\
      `[marginalia note]`\
      `[marginalia note]`\
      `[marginalia note]`
    ],
  )
]

The implementation of each of these is as follows.

+ *Marginnote:* This is how a `#marginnote[...]` behaves.#marginnote[Not numbered, 10pt.]
+ *Mn:* This is how a `#mn[...]` behaves.#mn[Numbered, footnotesize.]
+ *Sidenote:* This is how a `#sn[...]` behaves.#sn[Numbered, footnotesize.]
+ *Lec:* This environment appears in the left column and requires two
  inputs: `#lec("Left Side")[Some text goes here.]`#lec("Left Side")[Some text goes here.]
+ *Marginfigure:* a `#notefigure` places a captioned figure into the
  margin.#notefigure(
    rect(width: 100%, height: 1.8cm, stroke: 0.8pt),
    caption: [Marginfigure],
  )
+ *Margintable:* a `#note` containing a table places a captioned table
  into the margin.#note(numbering: none)[
    #figure(
      table(
        columns: 2,
        stroke: 0.5pt,
        [NotesTeX], [*rocks!*],
      ),
      caption: [Margintable],
      kind: table,
    )
  ]

#remark[
  *Why use both `#marginnote` and `#sn`?* `#marginnote` never repositions
  while `#sn` numbers and dynamically aligns all side notes, figures, and
  tables — the `marginalia` package handles both cases.
]

= `amsthm` Environments <sec:amsthm>
`amsthm` environments become colored boxes with a left rule. Changing
the color is a one-line change in the `thmbox` calls at the top of this
file.

#definition[
  The *definition* environment — Cerulean left rule, tinted body.
]

#theorem[
  The *theorem* environment — Dandelion left rule, tinted body.
]

#lemma[
  The *lemma* environment — red left rule.
]

#proof[
  The *proof* environment — navy left rule.
]

#example[
  The *example* environment — black left rule.
]

#remark[
  The *remark* environment — green left rule. Coexists with margin
  notes.#mn[Coexistence of `amsthm` environments and `mn`]
]

= Fullpage Environment <sec:fullpage>
The `fullpage` environment spans the text width plus the margin. In
Typst it maps to marginalia's `#wideblock`:

#wideblock[
  #rect(width: 100%, height: auto, stroke: (top: 0.5pt, bottom: 0.5pt), inset: 8pt)[
    This block extends into the margin column — the `fullpage`
    environment of the original class, useful for long equations and
    wide figures.
  ]
]

#remark[
  `wideblock` cannot break across pages; one `wideblock` per page, like
  the `minipage` limitation of the original.
]

== Known Issues with Fullpage
#remark[
  Since `wideblock` is a single block, it does not split over multiple
  pages — a new `wideblock` per page is required, same as the original
  `minipage`-based environment.
]

= The Part Environment <sec:part>
In the original Jhep format, `\part` is plain. In NotesTeX it produces a
large title with a "PART" box in the margin, as shown at the start of
each part of this document.

#part[Advanced]

= Page Dimensions
NotesTeX relies on `geometry`; the Typst port expresses the same numbers
through `marginalia.setup`:

#raw(
  block: true,
  lang: "typst",
  "#show: marginalia.setup.with(
  inner: (far: 0.94in, width: 0pt, sep: 0pt),
  outer: (far: 0.43in, width: 1.7in, sep: 0.17in),
  top: 0.6in,
  bottom: 1in,
)",
)

Increasing the outer `width` widens the margin column; reduce it or grow
`inner`/`outer` `far` to keep the text column proportionate.

= Fancyhdr Layout
The header spans the whole page width — section name on the left,
subsection and page number on the right — via `marginalia.header` and
`hydra` for the running headings.

= Alternative Language Integration
For languages written right to left it is possible to use this template;
suggestions are welcome for a more comprehensive language integration.

= License <sec:license>
Aditya Dhumuntarao does not own the copyright to the original package,
`jheppub.sty`. All modifications have been approved by the Jhep
Editorial committee, and permission has been attributed to Aditya to
distribute freely the modified version, known as `NotesTeX.sty`.

This work may be distributed and/or modified under the conditions of the
LaTeX Project Public License, either version 1.3 of this license or (at
your option) any later version.#footnote[Please contact the original
author with any questions.]
