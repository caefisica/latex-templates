# LaTeX templates

[![previews](https://github.com/caefisica/latex-templates/actions/workflows/previews.yml/badge.svg)](https://github.com/caefisica/latex-templates/actions/workflows/previews.yml)

Document templates for physics students by
[@caefisica](https://github.com/caefisica). Each design ships in both LaTeX
and Typst with the same look.

![Templates rendered](previews/hero.png)

## Get Started

Copy a template folder and compile `main.tex` or `main.typ`:

- LaTeX: `latexmk -pdf main.tex`, or open the repo in the included
  [devcontainer](.devcontainer/devcontainer.json).
- Typst: `typst compile --root . templates/<name>/main.typ` from the repo
  root, or paste the folder into a new [typst.app](https://typst.app)
  project.

Templates import shared code from [`lib/`](lib/), so keep it next to
`templates/` when copying.

## Catalogue

| @caefisica slides | LA-CoNGA slides | Lab report |
| :---: | :---: | :---: |
| ![caefisica](previews/caefisica.png) | ![laconga](previews/laconga.png) | ![lab-report](previews/lab-report.png) |
| [LaTeX](templates/caefisica/main.tex) · [Typst](templates/caefisica/main.typ) | [LaTeX](templates/laconga/main.tex) · [Typst](templates/laconga/main.typ) | [LaTeX](templates/lab-report/main.tex) · [Typst](templates/lab-report/main.typ) |
| 16:9 slides in the @caefisica theme: custom blocks, alert boxes and code listings. | Beamer theme from the LA-CoNGA project, built on swappable slide backgrounds. | Course lab report: numbered sections, equations and tables. |

| UNMSM thesis | Article (APA / APS) | NotesTeX notes |
| :---: | :---: | :---: |
| ![thesis](previews/thesis.png) | ![article](previews/article.png) | ![notestex](previews/notestex.png) |
| [LaTeX](templates/thesis/main.tex) · [Typst](templates/thesis/main.typ) | [LaTeX](templates/article/main.tex) · [Typst](templates/article/main.typ) | [LaTeX](templates/notestex/main.tex) · [Typst](templates/notestex/main.typ) |
| `Thesis` class from the Faculty of Physical Sciences: title page, chapters and appendices. | Switch APA (author-year) / APS (numbered) references with one line. | Margin-note style notes (internal use). |

Use LaTeX where a journal or university requires it (arXiv, revtex, the
UNMSM thesis class) and Typst everywhere else. Set the document language
with a class option in LaTeX or `set text(lang: "...")` in Typst. The demo
content ships in Spanish because that is what most users write.
