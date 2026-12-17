// Informe de laboratorio — plantilla Typst para cursos de física.
// Reemplaza los campos del encabezado y escribe el contenido.

#let principal = rgb(79, 105, 217)
#let cuerpo = rgb(33, 37, 41)

#set page(
  paper: "a4",
  margin: (x: 2.5cm, y: 2.5cm),
  numbering: "1 / 1",
  header: align(right)[
    #text(size: 8pt, fill: luma(120))[Laboratorio de Física — CAE Física]
  ],
)
#set text(font: ("Libertinus Serif", "Liberation Serif"), size: 11pt, lang: "es")
#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.")
#set math.equation(numbering: "(1)")
#show heading: set text(fill: cuerpo)
#show heading.where(level: 1): it => {
  v(0.8em)
  it
  v(0.2em)
}
#set figure.caption(separator: [. ])
#show figure.caption: set text(size: 9pt)

// Encabezado del informe.
#align(center)[
  #text(size: 1.5em, weight: "bold", fill: principal)[
    Título del experimento
  ]
  #v(0.4em)
  #line(length: 60%, stroke: 1.5pt + principal)
  #v(0.8em)
  #text(size: 1em)[
    Primer Autor#super[1] #h(1em) Segundo Autor#super[2]
  ]
  #v(0.3em)
  #text(size: 0.85em)[
    #super[1] Facultad de Ciencias Físicas, UNMSM \
    #super[2] Escuela Profesional de Física, UNMSM
  ]
  #v(0.3em)
  #text(size: 0.85em, fill: luma(100))[
    Curso: Laboratorio de Física I — Fecha: #datetime.today().display()
  ]
]

#v(1em)

*Resumen* — Escribe aquí un resumen breve del experimento: el objetivo, el
método empleado y el resultado principal obtenido.

= Introducción

Presenta el contexto del experimento y su objetivo. Las ecuaciones se escriben
entre símbolos de dólar y quedan numeradas automáticamente:

$ E = m c^2 $ <einstein>

Puedes referenciarlas con `@`: la ecuación @einstein es la relación
masa-energía.

= Marco teórico

Desarrolla la teoría que el experimento pone a prueba. Las tablas se crean con
`table`:

#figure(
  table(
    columns: 3,
    align: center + horizon,
    table.header([*Magnitud*], [*Símbolo*], [*Unidad*]),
    [Masa], [$m$], [kg],
    [Velocidad], [$v$], [m/s],
    [Energía], [$E$], [J],
  ),
  caption: [Magnitudes medidas en el experimento],
) <tabla>

= Montaje experimental

Describe el arreglo y los instrumentos. Agrega fotografías del montaje con
`#figure(image(...), caption: [...])` y referencia la tabla @tabla según sea
necesario.

= Resultados y discusión

Presenta las mediciones con su incertidumbre, $x = (1.24 plus.minus 0.03)$
unidades, y discute las fuentes de error.

= Conclusiones

Resume los hallazgos principales y su interpretación física.

= Referencias

- [1] A. Autor, _Título del artículo_, Revista, año.
- [2] B. Autor, _Título del libro_, Editorial, año.
