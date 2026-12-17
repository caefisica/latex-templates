// "@caefisica" Typst theme, ported from the beamer template in
// templates/caefisica/main.tex. Built on touying's `university` theme:
// https://typst.app/universe/package/touying
//
// Usage:
//   #import "lib.typ": *
//   #show: caefisica-theme.with(config-info(
//     title: [Un título interesante],
//     author: [Primer autor],
//     institution: [\@caefisica],
//   ))
//   #show: caefisica-styles
//   #title-slide()

#import "@preview/touying:0.6.1": *
#import themes.university: slide, focus-slide, matrix-slide, university-theme
#import "../../lib/caefisica.typ": *

// Section slide with the wave line under the title, like the beamer
// template. Defined before `caefisica-theme`: Typst captures bindings at
// definition time.
#let new-section-slide(config: (:), level: 1, numbered: true, body) = touying-slide-wrapper(self => {
  let slide-body = {
    set align(horizon)
    show: pad.with(20%)
    set text(size: 1.5em, fill: primary, weight: "bold")
    stack(
      dir: ttb,
      spacing: .65em,
      utils.display-current-heading(level: level, numbered: numbered),
      image("figures/wave-line-png.png", height: 1em),
    )
    body
  }
  touying-slide(self: self, config: config, slide-body)
})

// The beamer footer was a single primary-color band with
// "author [institution]" on the left and "n / total" on the right.
#let caefisica-theme(..args) = university-theme(
  aspect-ratio: "16-9",
  config-colors(
    primary: primary,
    secondary: primary,
    tertiary: primary,
    neutral-darkest: ink,
  ),
  footer-columns: (1fr, 1fr, 1fr),
  footer-a: self => self.info.author,
  footer-b: self => self.info.institution,
  // The beamer theme's logo is a wide band; it looks wrong in the
  // header, so the header only shows the current section.
  header-right: self => box(utils.display-current-heading(level: 1)),
  footer-c: self => {
    h(1fr)
    context utils.slide-counter.display() + " / " + utils.last-slide-number
    h(1fr)
  },
  config-common(new-section-slide-fn: new-section-slide),
  ..args,
)

// Document styles the theme cannot set by itself. Apply after the theme
// with `#show: caefisica-styles`.
#let caefisica-styles(body) = {
  set text(font: ("Liberation Sans", "DejaVu Sans"))
  show heading.where(level: 1): set heading(numbering: "I.")
  show raw.where(block: true): set block(
    fill: code-bg,
    inset: 8pt,
    width: 100%,
    radius: 2pt,
  )
  show raw.where(block: true): set text(size: 0.6em)
  set list(spacing: 1em)
  set enum(spacing: 1em)
  body
}

// Title slide with the theme's line under the title.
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
    text(size: 1.8em, fill: primary, strong(info.title))
    v(0.15em)
    // The original theme's \Linea.
    line(length: 60%, stroke: 2.5pt + primary)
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
        ..authors.map(author => text(fill: ink, author))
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
