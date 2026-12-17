#import "lib.typ": *

#show: caefisica-theme.with(
  config-info(
    title: [Un título interesante],
    short-title: [Título en el pie de página],
    subtitle: [Día 1: El subtítulo descriptivo],
    author: [Primer autor],
    authors: (
      [Primer autor\ Instituto 1],
      [Segundo autor\ Instituto 2],
    ),
    institution: [\@caefisica],
    date: datetime.today(),
    logo: image("figures/caefisica.png", height: 1.5em),
  ),
)
#show: caefisica-styles

#title-slide()

= Primera sección

== Tabla de contenido

#components.adaptive-columns(outline(title: none, depth: 1))

== Dos columnas y una imagen

#grid(
  columns: (1.4fr, 1fr),
  column-gutter: 1em,
  [
    Muchas veces es necesario utilizar imágenes para mantener el nivel de
    participación de los participantes. Nuestra plantilla tiene en mente el
    uso de imágenes en dos columnas, situación que suele causar problemas de
    alineación.
  ],
  figure(
    image("figures/image.jpg", height: 16em),
    caption: [Descripción de la imagen],
  ),
)

== Diapositiva con listas I

+ *Lista de primer nivel*
  + *Lista de segundo nivel* \
    Si deseas cambiar el estilo de las numeraciones utiliza `set
    enum(numbering: ...)` con `"a)"`, `"I."` o `"1."`.
  + *Una segunda lista de segundo nivel* \
    Para que los ítems aparezcan de a pocos, coloca `#pause` entre ellos.
+ *Segunda lista de primer nivel.*

== Diapositiva con listas II

- *Lista de primer nivel*
  - *Lista de segundo nivel* \
    En este caso se han utilizado las listas por defecto de Typst en ambos
    niveles.
  - *Una segunda lista de segundo nivel* \
    Es probable que quieras dar más detalles sobre lo que se realiza
    específicamente en este punto.
- *Segunda lista de primer nivel.*

== Diapositiva con listas III

#list(
  marker: $arrow.r.double$,
  [*Lista de primer nivel*
    #list(
      marker: $arrow.r$,
      [*Lista de segundo nivel* \
        Nótese que se ha pasado `marker:` a `#list` para cambiar el estilo.],
      [*Una segunda lista de segundo nivel*],
    )],
  [*Segunda lista de primer nivel.*],
)

= Segunda sección

== Diapositiva con solo texto

Typst genera el texto de relleno con el paquete `lorem` del estándar:
`#lorem(20)` produce #lorem(20)

== Diapositiva con código I

#include-code(read("code/sum.c"), lang: "c")

== Diapositiva con código II

#include-code(read("code/triangulo.f95"), lang: "fortran")

= Tercera sección

== Bloques I: Notificaciones

#info-box(title: [Bloque informativo])[
  En algunas ocasiones es necesario resaltar los conceptos más importantes en
  una sección más llamativa como esta.
]

Hay algunas cajas extra aparte de la predeterminada, como `#equation-box` para
resaltar algún teorema.

#equation-box[
  En ocasiones es necesario *resaltar* una ecuación:
  $ cal(H) = p^2 / (2 m) + 1 / 2 m omega^2 r^2 $
]

== Bloques II: Alertas

#info-box(title: [Alerta])[
  Esta es una alerta.
]

#alert-box(title: [Alerta])[
  Para mensajes de alerta, a veces es necesario algo más llamativo. Para usar
  este bloque utiliza `#alert-box(title: [Tu título])[...]`.
]

#focus-slide[
  #align(center + horizon)[#text(size: 2.5em, weight: "bold")[Fin]]
]
