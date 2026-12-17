// UNMSM thesis — Typst port of the Thesis.cls document
// (Facultad de Ciencias Físicas, Escuela Profesional de Física).
// The document variables below are the Thesis.cls "edit document
// variables" equivalents.
#import "@preview/hydra:0.6.2": hydra

#let univ-name = [Universidad Nacional Mayor de San Marcos]
#let thesis-title = [Análisis de la Dinámica Hamiltoniana del Trompo en Coordenadas Generalizadas]
#let author-name = "Juan Pérez Pérez"
#let supervisor-name = "Cesar Jimenez Tintaya"

#set page(
  paper: "a4",
  margin: (left: 1.2in, right: 1.0in, top: 0.6in, bottom: 0.8in),
  header: context [
    #set text(size: 9pt)
    #emph[#hydra(1)]#h(1fr)#counter(page).display()
  ],
)
#set text(size: 11pt, lang: "es")
#set par(leading: 1.0em, justify: true) // \setstretch{1.3}
#set heading(numbering: "1.1", supplement: "Capítulo")

// Chapters start on a new page and carry a "Capítulo N" / "Anexo N"
// label above the title, like the Thesis.cls chapter head.
#show heading.where(level: 1): it => {
  set block(below: 2em)
  if it.numbering != none {
    pagebreak(weak: true)
    v(1em)
  }
  text(size: 16pt, weight: "bold")[
    #if it.numbering != none {
      [#it.supplement #counter(heading).display(it.numbering)]
      linebreak()
    }
    #it.body
  ]
}

// -------------------------------------------------------------------
// TITLE PAGE
// -------------------------------------------------------------------
#page(header: none, numbering: none)[
  #align(center)[
    #text(size: 15pt, smallcaps[#univ-name]) \
    #text(size: 13pt)[Universidad del Perú, Decana de América] \
    #text(size: 13pt, smallcaps[Facultad de Ciencias Físicas]) \
    #text(size: 13pt, smallcaps[Escuela Profesional de Física])

    #v(1.5em)
    #image("figures/unmsm-logo.png", height: 20%)

    #v(1.5em)
    #text(size: 15pt, weight: "bold")[#thesis-title]

    #v(0.8em)
    #text(size: 13pt, smallcaps[Tesis]) \
    #text(size: 12pt)[Para optar el Título Profesional de Licenciado en Física]

    #v(1.2em)
    #text(size: 13pt, smallcaps[Autor]) \
    #author-name

    #v(1.2em)
    #text(size: 13pt, smallcaps[Asesor]) \
    #supervisor-name

    #v(1fr)
    Lima, Perú \
    2023
  ]
]

// -------------------------------------------------------------------
// FRONTMATTER (roman page numbers)
// -------------------------------------------------------------------
#set page(numbering: "i")
#counter(page).update(1)

#heading(level: 1, numbering: none)[Resumen]

El Perú se encuentra ubicado dentro del Cinturón Sísmico del Pacífico, por
lo que es una de las zonas sísmicas más activas del mundo. De acuerdo a la
teoría de los gaps sísmicos, es muy probable la ocurrencia de un sismo
tsunamigénico en la región central del Perú. En esta investigación se
propone desarrollar una metodología para obtener la distribución de la
fuente sísmica para sismos tsunamigénicos a partir de la inversión de
formas de onda de tsunami y datos geodésicos.

Se plantea las aplicaciones a eventos sísmicos y tsunamis que han afectado
el litoral costero peruano. Por ejemplo, el sismo y tsunami de Lima de
1940 (8.0 Mw), el sismo y tsunami de Huacho de 1966 (8.1 Mw), a partir de
la inversión de 3 registros mareográficos. El sismo y maremoto de Camaná
de 2001 (8.4 Mw) a partir de la inversión combinada de datos mareográficos
y geodésicos. El sismo y maremoto de Pisco 2007 (8.0 Mw), a partir de la
inversión de datos mareográficos. El sismo y maremoto de Chile 2014 (8.1
Mw) a partir de la inversión combinada de datos mareográficos y
geodésicos. Se enfatiza la aplicación de la prueba de confiabilidad para
evaluar la resolución y el rango de aplicación de los métodos sísmicos,
mareográfico y geodésico.

Se ha implementado un procedimiento numérico para el pronóstico de
parámetros del tsunami (máxima altura y tiempo de arribo) a partir de una
base de datos de fuentes sísmicas unitarias pre-simuladas.

Los resultados de esta investigación permitirán obtener la distribución de
las asperezas (zonas de mayor liberación de energía sísmica), lo cual
permitirá desarrollar planes de prevención, previsión y mitigación de
desastres por fenómenos naturales.

*Palabras clave*: clave1, clave2, clave3.

#heading(level: 1, numbering: none)[Agradecimientos]

The acknowledgements and the people to thank go here, don't forget to
include your project advisor#sym.dots

#heading(level: 1, numbering: none)[Índice general]
#outline(indent: auto)

#heading(level: 1, numbering: none)[Índice de figuras]
#outline(target: figure.where(kind: image))

#heading(level: 1, numbering: none)[Índice de cuadros]
#outline(target: figure.where(kind: table))

#heading(level: 1, numbering: none)[Abreviaciones]
#table(
  columns: 2,
  stroke: none,
  [*LAH*], [#strong[L]ist #strong[A]bbreviations #strong[H]ere],
)

#page(header: none)[
  #set page(numbering: "i")
  #align(center + horizon)[
    #emph[Dedicado a mis Padres ... #sym.dots]
  ]
]

// -------------------------------------------------------------------
// MAINMATTER (arabic page numbers)
// -------------------------------------------------------------------
#set page(numbering: "1")
#counter(page).update(1)
#counter(heading).update(0)

#include "chapters/chapter1.typ"
#include "chapters/chapter2.typ"
#include "chapters/chapter3.typ"
#include "chapters/chapter4.typ"
#include "chapters/chapter5.typ"

// -------------------------------------------------------------------
// APPENDICES
// -------------------------------------------------------------------
#counter(heading).update(0)
#set heading(numbering: "A.1", supplement: "Anexo")

#include "appendices/AppendixA.typ"
#include "appendices/AppendixB.typ"
// #include "appendices/AppendixTemplate.typ"

// -------------------------------------------------------------------
// BIBLIOGRAPHY
// -------------------------------------------------------------------
#heading(level: 1, numbering: none)[Referencias]
#bibliography("references.bib", style: "ieee")
