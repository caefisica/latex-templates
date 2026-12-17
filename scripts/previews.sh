#!/usr/bin/env bash
# Compila cada plantilla (latex/**/main.tex, typst/**/main.typ) y guarda
# la primera página del PDF como PNG en previews/, replicando la ruta de
# la plantilla. Requiere tectonic o latexmk, typst y pdftoppm.
set -euo pipefail
cd "$(dirname "$0")/.."

find latex typst \( -name 'main.tex' -o -name 'main.typ' \) | sort | while IFS= read -r f; do
  d=${f%/*}
  echo "== $f"
  case $f in
    *.tex)
      if command -v tectonic >/dev/null; then
        (cd "$d" && tectonic main.tex)
      else
        (cd "$d" && latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex)
      fi
      ;;
    *.typ) typst compile "$f" "$d/main.pdf" ;;
  esac
  mkdir -p "previews/$(dirname "$d")"
  pdftoppm -png -r 60 -f 1 -l 1 -singlefile "$d/main.pdf" "previews/$d"
done
