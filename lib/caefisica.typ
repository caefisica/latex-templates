// Shared building blocks for the @caefisica Typst templates: the brand
// palette and the box components, ported from the beamer theme in
// templates/caefisica.

// Palette (components/config.tex in the original beamer theme).
#let primary = rgb(79, 105, 217)
#let alert = rgb(230, 57, 70)
#let grey = rgb(216, 219, 226)
#let ink = rgb(33, 37, 41)
#let code-bg = rgb(219, 252, 255)

// Info box: the title sits on a primary-color band, like the `block`
// environments of the beamer template.
#let info-box(title: none, body) = {
  stack(
    dir: ttb,
    spacing: 0pt,
    align(
      center,
      block(
        fill: primary,
        inset: (x: 0.9em, y: 0.3em),
        radius: (top: 3pt, bottom: 0pt),
        text(fill: white, weight: "bold", size: 0.75em, title),
      ),
    ),
    block(
      width: 100%,
      fill: primary.lighten(90%),
      inset: 0.7em,
      radius: (bottom: 3pt),
      body,
    ),
  )
}

// Equation or theorem box with a left sidebar.
#let equation-box(body) = block(
  width: 100%,
  fill: primary.lighten(90%),
  stroke: (left: 3pt + primary.darken(25%)),
  inset: 0.7em,
  body,
)

// Alert box: the beamer theme's `alertbox` environment.
#let alert-box(title: none, body) = block(
  width: 100%,
  fill: alert.lighten(95%),
  stroke: (left: 3pt + alert),
  inset: (left: 1em, rest: 0.7em),
  {
    if title != none {
      box(
        fill: alert,
        inset: (x: 5pt, y: 2pt),
        radius: 2pt,
        text(fill: white, weight: "bold", size: 0.8em, title),
      )
      v(0.4em)
    }
    body
  },
)

// Include a code file with the template style. Typst resolves paths
// relative to the file that calls `read`, so the caller reads the file:
//   #include-code(read("code/sum.c"), lang: "c")
#let include-code(content, lang: none) = raw(
  block: true,
  lang: lang,
  content,
)
