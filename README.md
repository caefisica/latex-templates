# Plantillas para física

Plantillas de documentos para estudiantes de física, en LaTeX y en Typst.
Usa LaTeX cuando la revista o la universidad lo exija (arXiv, revtex, la
tesis de la UNMSM); usa Typst para presentaciones e informes, donde
compila al instante y los errores se entienden.

## Uso

Cada carpeta de `latex/` y `typst/` es una plantilla. Copia la carpeta y
parte de su `main.tex` o `main.typ`, que compila tal cual.

- **LaTeX**: compila con `latexmk -pdf main.tex` o abre el repositorio en
  el [devcontainer](.devcontainer/devcontainer.json) incluido.
- **Typst**: compila con `typst compile main.typ`, o pega la carpeta en
  un proyecto nuevo de [typst.app](https://typst.app).

## Plantillas en Typst

| Presentación | Informe de laboratorio |
| :---: | :---: |
| ![Presentación cae](previews/typst/presentaciones/cae.png) | ![Informe de laboratorio](previews/typst/informes/laboratorio.png) |
| [`typst/presentaciones/cae`](typst/presentaciones/cae) | [`typst/informes/laboratorio`](typst/informes/laboratorio) |
| Diapositivas 16:9 con el tema del CAE, sobre [touying](https://typst.app/universe/package/touying). | Informe con secciones numeradas, ecuaciones y tablas. |

## Plantillas en LaTeX

| Presentación CAE | Presentación LA-CoNGA | Notas NotesTeX |
| :---: | :---: | :---: |
| ![Beamer cae](previews/latex/beamer/cae.png) | ![Beamer LA-CoNGA](previews/latex/beamer/laconga.png) | ![NotesTeX](previews/latex/internas/notestex.png) |
| [`latex/beamer/cae`](latex/beamer/cae) | [`latex/beamer/laconga`](latex/beamer/laconga) | [`latex/internas/notestex`](latex/internas/notestex) |
| Tema beamer del CAE con bloques y cajas propias. | Tema beamer del proyecto LA-CoNGA. | Apuntes con notas al margen (uso interno). |

| Tesis UNMSM | Artículo APA | Artículo APS | Artículo básico |
| :---: | :---: | :---: | :---: |
| ![Tesis](previews/latex/articulos/tesis.png) | ![APA](previews/latex/articulos/apa.png) | ![APS](previews/latex/articulos/aps.png) | ![Básico](previews/latex/articulos/basico.png) |
| [`latex/articulos/tesis`](latex/articulos/tesis) | [`latex/articulos/apa`](latex/articulos/apa) | [`latex/articulos/aps`](latex/articulos/aps) | [`latex/articulos/basico`](latex/articulos/basico) |
| Clase `Thesis` de la Facultad de Ciencias Físicas, con capítulos y anexos. | Formato APA con bibliografía. | Formato APS con bibliografía. | Artículo mínimo para empezar. |

Las imágenes de esta página las regenera el flujo
[`previews.yml`](.github/workflows/previews.yml) cada vez que cambia
`master`; el mismo flujo compila todas las plantillas en cada pull
request.
