// LA-CoNGA presentation — Typst port of the beamer template.
// The design is a set of full-slide background images
// (laconga-1.jpg … laconga-9.jpg), picked per slide:
//
//   1, 2, 3  title slide (flags, partners, universities)
//   4        section opener
//   5, 6     content with colour gradient
//   7, 8     plain content (5 and 7 carry a footer)
//   9        closing slide (contact info is baked in)

#set page(paper: "presentation-16-9", margin: 0pt)
#set text(size: 18pt, lang: "es")
#set math.equation(numbering: "(1)")
#set list(marker: text(fill: rgb(212, 26, 17))[▸])
// Section titles render white inside the opener's blue band; the
// overview's outline renders the heading body unstyled.
#show heading.where(level: 1): it => text(
  fill: white,
  size: 28pt,
  weight: "bold",
  it.body,
)

#let laconga-page(bg-file, body) = page(
  background: image(bg-file, width: 100%, height: 100%),
  margin: 0pt,
  body,
)

// Content slide: white title in the header band, body in the white
// area below.
#let slide(bg: "laconga-8.jpg", title: none, body) = laconga-page(bg)[
  #if title != none {
    place(
      top + left, dx: 1.6cm, dy: 0.42cm,
      text(fill: white, size: 16pt, title),
    )
  }
  #pad(x: 1.6cm, y: 2.3cm, body)
]

// Section opener on background 4: the title sits inside the central
// blue band. A `place`d heading still feeds the overview's #outline.
#let section-slide(body) = laconga-page("laconga-4.jpg")[
  #align(center + horizon, heading(level: 1, numbering: none, body))
]

// -------------------------------------------------------------------
// Title slide — pick background 1 (flags), 2 (partners) or 3
// (universities).
#laconga-page("laconga-1.jpg")[
  #align(center + horizon)[
    #pad(bottom: 3.5cm)[
      #text(fill: white, size: 32pt, weight: "bold")[Plantilla LA-CoNGA]

      #v(1.5em)
      #text(fill: white)[Pedro Pérez]

      #v(0.5em)
      #text(fill: white, size: 0.8em)[
        LA-CoNGA-physics

        #emph[pedro.perez\@laconga.redclara.net]
      ]
    ]
  ]
]

#slide(title: [Overview])[
  #outline(title: none, depth: 1)
]

#section-slide[First Section]

#slide(bg: "laconga-7.jpg", title: [Guía general])[
  #grid(
    columns: (1.2fr, 1fr),
    gutter: 1.2em,
    [
      - Esta plantilla está basada en imágenes jpg de fondo
      - Hay que ir alternando la imagen del fondo según se necesite. Se
        hace con el argumento `bg` de `#slide`.
      - El contenido está "flotando" sobre la imagen de fondo. En esta
        lámina se usa `laconga-7.jpg` (ver el pie de página).
    ],
    [
      Hay 9 imágenes para el fondo (`laconga-*.jpg`)
      - Portadas: números 1, 2 y 3
      - Inicio de sección: número 4
      - Contenido: números 5, 6, 7 y 8
        - 5 y 6 tienen gradiente de color
        - 5 y 7 tienen pie de página
      - Final (contacto): número 9
    ],
  )
]

#slide(title: [Ecuaciones #emph[serif]])[
  $ P^2 = P^mu P_mu = m^2 $
  $ x^2 + y^2 = r^2 $
]

#slide(title: [Paragraphs of Text])[
  Sed iaculis dapibus gravida. Morbi sed tortor erat, nec interdum arcu.
  Sed id lorem lectus. Quisque viverra augue id sem ornare non aliquam
  nibh tristique. Aenean in ligula nisl. Nulla sed tellus ipsum. Donec
  vestibulum ligula non lorem vulputate fermentum accumsan neque mollis.

  Sed diam enim, sagittis nec condimentum sit amet, ullamcorper sit amet
  libero. Aliquam vel dui orci, a porta odio. Nullam id suscipit ipsum.
  Aenean lobortis commodo sem, ut commodo leo gravida vitae.
  Pellentesque vehicula ante iaculis arcu pretium rutrum eget sit amet
  purus. Integer ornare nulla quis neque ultrices lobortis. Vestibulum
  ultrices tincidunt libero, quis commodo erat ullamcorper id.
]

#slide(title: [Bullet Points])[
  - Lorem ipsum dolor sit amet, consectetur adipiscing elit
  - Aliquam blandit faucibus nisi, sit amet dapibus enim tempus eu
  - Nulla commodo, erat quis gravida posuere, elit lacus lobortis est,
    quis porttitor odio mauris at libero
  - Nam cursus est eget velit posuere pellentesque
  - Vestibulum faucibus velit a augue condimentum quis convallis nulla
    gravida
]

#slide(title: [Blocks of Highlighted Text])[
  #grid(
    columns: 3,
    gutter: 0.8em,
    ..(
      [Block 1 — Lorem ipsum dolor sit amet, consectetur adipiscing
        elit. Integer lectus nisl, ultricies in feugiat rutrum.],
      [Block 2 — Pellentesque sed tellus purus. Class aptent taciti
        sociosqu ad litora torquent per conubia nostra.],
      [Block 3 — Suspendisse tincidunt sagittis gravida. Curabitur
        condimentum, enim sed venenatis rutrum.],
    ).map(b => block(
      fill: rgb(230, 235, 245),
      radius: 4pt,
      inset: 0.8em,
      text(size: 0.85em, b),
    )),
  )
]

#slide(title: [Multiple Columns])[
  #grid(
    columns: (1fr, 1fr),
    gutter: 1.5em,
    [
      *Heading*
      + Statement
      + Explanation
      + Example
    ],
    [Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer
      lectus nisl, ultricies in feugiat rutrum, porttitor sit amet
      augue. Aliquam ut tortor mauris. Sed volutpat ante purus, quis
      accumsan dolor.],
  )
]

#section-slide[Second Section]

#slide(title: [Table])[
  #figure(
    table(
      columns: 3,
      stroke: none,
      table.hline(),
      [*Treatments*], [*Response 1*], [*Response 2*],
      table.hline(),
      [Treatment 1], [0.0003262], [0.562],
      [Treatment 2], [0.0015681], [0.910],
      [Treatment 3], [0.0009271], [0.296],
      table.hline(),
    ),
    caption: [Table caption],
    kind: table,
  )
]

#slide(title: [Theorem])[
  #block(
    fill: rgb(230, 235, 245),
    radius: 4pt,
    inset: 0.9em,
  )[
    *Theorem* (Mass–energy equivalence). $E = m c^2$
  ]
]

#slide(title: [Verbatim])[
  #block(
    fill: rgb(230, 235, 245),
    radius: 4pt,
    inset: 0.9em,
  )[
    *Example* (Theorem Slide Code).
    #raw(
      block: true,
      lang: "typst",
      "#slide(title: [Theorem])[
  Theorem (Mass–energy equivalence): $E = m c^2$
]",
    )
  ]
]

#slide(title: [Citation])[
  This statement requires citation (Smith, 2012).
]

#slide(title: [References])[
  #text(size: 0.8em)[
    John Smith (2012). Title of the publication. #emph[Journal Name]
    12(3), 45–678.
  ]
]

#laconga-page("laconga-9.jpg")[]
