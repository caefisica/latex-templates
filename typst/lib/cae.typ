// Shared building blocks for the CAE Typst templates: the brand palette
// and the box components, ported from the beamer theme in
// latex/presentations/cae.

// Palette (components/config.tex in the original beamer theme).
#let principal = rgb(79, 105, 217)
#let color-alerta = rgb(230, 57, 70)
#let gris = rgb(216, 219, 226)
#let cuerpo = rgb(33, 37, 41)
#let fondo-codigo = rgb(219, 252, 255)

// Info box: the title sits on a primary-color band, like the `block`
// environments of the beamer template.
#let bloque(titulo: none, body) = {
  stack(
    dir: ttb,
    spacing: 0pt,
    align(
      center,
      block(
        fill: principal,
        inset: (x: 0.9em, y: 0.3em),
        radius: (top: 3pt, bottom: 0pt),
        text(fill: white, weight: "bold", size: 0.75em, titulo),
      ),
    ),
    block(
      width: 100%,
      fill: principal.lighten(90%),
      inset: 0.7em,
      radius: (bottom: 3pt),
      body,
    ),
  )
}

// Equation or theorem box with a left sidebar.
#let ecuacion(body) = block(
  width: 100%,
  fill: principal.lighten(90%),
  stroke: (left: 3pt + principal.darken(25%)),
  inset: 0.7em,
  body,
)

// Alert box: the beamer theme's `cajadealerta`.
#let caja-alerta(titulo: none, body) = block(
  width: 100%,
  fill: color-alerta.lighten(95%),
  stroke: (left: 3pt + color-alerta),
  inset: (left: 1em, rest: 0.7em),
  {
    if titulo != none {
      box(
        fill: color-alerta,
        inset: (x: 5pt, y: 2pt),
        radius: 2pt,
        text(fill: white, weight: "bold", size: 0.8em, titulo),
      )
      v(0.4em)
    }
    body
  },
)

// Include a code file with the template style. Typst resolves paths
// relative to the file that calls `read`, so the caller reads the file:
//   #incluye-codigo(read("code/sum.c"), lang: "c")
#let incluye-codigo(contenido, lang: none) = raw(
  block: true,
  lang: lang,
  contenido,
)
