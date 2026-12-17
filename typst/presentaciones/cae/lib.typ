// Tema "cae" para Typst, portado desde la plantilla beamer de
// latex/beamer/cae. Se apoya en el tema `university` de touying:
// https://typst.app/universe/package/touying
//
// Uso:
//   #import "lib.typ": *
//   #show: cae-theme.with(config-info(
//     title: [Un título interesante],
//     author: [Primer autor],
//     institution: [CAE Física],
//   ))
//   #show: cae-styles
//   #title-slide()

#import "@preview/touying:0.6.1": *
#import themes.university: slide, focus-slide, matrix-slide, university-theme

// Paleta de la plantilla original (componentes/config.tex).
#let principal = rgb(79, 105, 217)
#let color-alerta = rgb(230, 57, 70)
#let gris = rgb(216, 219, 226)
#let cuerpo = rgb(33, 37, 41)
#let fondo-codigo = rgb(219, 252, 255)

// Diapositiva de sección con la línea ondulada bajo el título,
// como en la plantilla beamer.
#let new-section-slide(config: (:), level: 1, numbered: true, body) = touying-slide-wrapper(self => {
  let slide-body = {
    set align(horizon)
    show: pad.with(20%)
    set text(size: 1.5em, fill: principal, weight: "bold")
    stack(
      dir: ttb,
      spacing: .65em,
      utils.display-current-heading(level: level, numbered: numbered),
      image("figuras/wave-line-png.png", height: 1em),
    )
    body
  }
  touying-slide(self: self, config: config, slide-body)
})

// El pie del tema beamer era una sola banda del color principal con
// "autor [institución]" a la izquierda y "n / total" a la derecha.
#let cae-theme(..args) = university-theme(
  aspect-ratio: "16-9",
  config-colors(
    primary: principal,
    secondary: principal,
    tertiary: principal,
    neutral-darkest: cuerpo,
  ),
  footer-columns: (1fr, 1fr, 1fr),
  footer-a: self => self.info.author,
  footer-b: self => self.info.institution,
  // El logo del tema beamer era una banda ancha; en la cabecera queda
  // mal, así que solo mostramos la sección actual.
  header-right: self => box(utils.display-current-heading(level: 1)),
  footer-c: self => {
    h(1fr)
    context utils.slide-counter.display() + " / " + utils.last-slide-number
    h(1fr)
  },
  config-common(new-section-slide-fn: new-section-slide),
  ..args,
)

// Estilos de documento que el tema no puede fijar por sí mismo.
// Aplícalos después del tema con `#show: cae-styles`.
#let cae-styles(body) = {
  set text(font: ("Liberation Sans", "DejaVu Sans"))
  show heading.where(level: 1): set heading(numbering: "I.")
  show raw.where(block: true): set block(
    fill: fondo-codigo,
    inset: 8pt,
    width: 100%,
    radius: 2pt,
  )
  show raw.where(block: true): set text(size: 0.6em)
  set list(spacing: 1em)
  set enum(spacing: 1em)
  body
}

// Portada con la línea característica bajo el título.
#let title-slide(config: (:), ..args) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config,
    config-common(freeze-slide-counter: true),
  )
  let info = self.info + args.named()
  let authors = info.at("authors", default: info.at("author", default: none))
  if type(authors) != array {
    authors = (authors,)
  }
  let body = {
    set align(center + horizon)
    text(size: 1.8em, fill: principal, strong(info.title))
    v(0.15em)
    // La \Linea del tema original.
    line(length: 60%, stroke: 2.5pt + principal)
    if info.at("subtitle", default: none) != none {
      v(0.4em)
      text(size: 1.2em, info.subtitle)
    }
    v(0.6em)
    set text(size: .8em)
    if authors != none {
      grid(
        columns: (1fr,) * calc.min(authors.len(), 3),
        column-gutter: 1em,
        row-gutter: 1em,
        ..authors.map(author => text(fill: cuerpo, author))
      )
    }
    v(1em)
    if info.at("institution", default: none) != none {
      parbreak()
      text(size: .9em, info.institution)
    }
    if info.at("date", default: none) != none {
      parbreak()
      text(size: .8em, utils.display-info-date(self))
    }
  }
  touying-slide(self: self, body)
})

// Bloque informativo: título en banda del color principal, como los
// `block` de la plantilla beamer.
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

// Caja para ecuaciones o teoremas: barra lateral izquierda.
#let ecuacion(body) = block(
  width: 100%,
  fill: principal.lighten(90%),
  stroke: (left: 3pt + principal.darken(25%)),
  inset: 0.7em,
  body,
)

// Caja de alerta: equivalente a `cajadealerta` del tema beamer.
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

// Incluye un archivo de código con el estilo de la plantilla.
#let incluye-codigo(ruta, lang: none) = raw(
  block: true,
  lang: lang,
  read(ruta),
)
