// Research article. The bibliography style is a variable:
//   "apa" — author-year references (default)
//   "aps" — numbered references + line numbers for peer review
// Change `set text(lang: "es")` to "en" for an English document with
// the same template.
#import "../../lib/caefisica.typ": primary

#let style = "apa" // or "aps"

#set page(paper: "a4", margin: 22mm)
#set text(size: 11pt, lang: "es")
#set par(leading: 0.75em, justify: true)
#set math.equation(numbering: "(1)")
#set heading(numbering: "1.")
#if style == "aps" {
  set par.line(numbering: "1")
}

#show link: set text(fill: blue)
#show cite: set text(fill: blue)
#set bibliography(style: if style == "aps" { "ieee" } else { "apa" })

#align(center)[
  #text(size: 17pt, weight: "bold")[Formato de Artículo de Investigación]

  #v(1em)
  Primer Autor

  Universidad Nacional Mayor de San Marcos

  #emph[autor\@unmsm.edu.pe]
]

#v(1.5em)

#align(center, text(weight: "bold", smallcaps[Resumen]))
#pad(x: 2em)[
  Aqui va el Resumen del trabajo de investigación. Este formato puede ser
  utilizado durante el proceso de revisión por pares.

  *Palabras clave*: clave1, clave2, clave3.
]

#v(0.5em)
#align(center, text(weight: "bold")[Format of Research Paper])
#align(center, text(weight: "bold", smallcaps[Abstract]))
#pad(x: 2em)[
  Here is the Abstract of the research. This format can be used in the
  peer review process.

  *Keywords*: key1, key2, key3.
]

= Introducción

Esto es la introduccion. Las citaciones se realizan de esta manera:
@apellido2018. Las referencias se colocan de acuerdo al orden de
aparición de las citaciones @benny2018, de acuerdo al formato APS
@okada1992.

$ F_e = k (q_1 q_2) / r^2 $

=== Área de estudio

=== Antecedentes

= Datos

Ejemplo de ecuacion:

$ s(t) = u(t) * f(Q, t) * I(t) $ <eq-datos>

= Metodología

Ejemplo de ecuacion larga:

$ (partial M) / (partial t)
  + partial / (partial x) (M^2 / D)
  + partial / (partial x) (M N / D)
  = -g D (partial eta) / (partial x)
    - (g n^2) / D^(7\/3) M sqrt(M^2 + N^2) $ <eq-metodo>

#figure(
  image("images/figura.png", width: 64%),
  caption: [Ejemplo de Figura.],
) <figura1>

#figure(
  table(
    columns: 4,
    stroke: none,
    table.hline(),
    [$N$], [$v_p$ (km/s)], [$rho$ (g/cm³)], [$t$ (km)],
    table.hline(),
    [1], [1.50], [1.02], [4.2],
    [2], [5.66], [2.60], [2.0],
    [3], [5.92], [2.60], [8.0],
    [4], [6.20], [2.90], [12.0],
    [5], [6.44], [3.38], [8.0],
    [6], [6.87], [3.38], [20.0],
    [7], [7.92], [3.37], [0.0],
    table.hline(),
  ),
  caption: [Modelo de Tabla.],
  kind: table,
) <tabla1>

= Resultados y Discusión

Ecuacion con una integral:

$ M_0 = (4 pi rho v^3 R_t) / R_(theta phi)
        integral_(tau_1)^(tau_2) s(t) d t $ <eq-3>

$ A = integral_a^b f(x) d x $ <eq-4>

La ecuación de Schrodinger $hat(H) Psi = E Psi$ es una ecuación de
valores propios.

$ i planck.reduce (partial) / (partial t) |Psi(t)angle.r
  = H |Psi(t)angle.r $

= Conclusiones

Aqui van las conclusiones

De acuerdo a la @figura1, los valores maximo y minimo son 2.5 y -0.8.

#heading(numbering: none)[Agradecimientos]

Aqui van los agradecimientos. Primero se agradece a las personas y luego
a las instituciones.

#bibliography("references.bib")
