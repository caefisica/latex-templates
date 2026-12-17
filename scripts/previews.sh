#!/usr/bin/env bash
# Compiles every template (latex/**/main.tex, typst/**/main.typ) and
# saves the first page of each PDF as a PNG under previews/, mirroring
# the template's path. Requires tectonic or latexmk, typst and pdftoppm.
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
    # --root . lets templates import the shared typst/lib/ helpers.
    *.typ) typst compile --root . "$f" "$d/main.pdf" ;;
  esac
  mkdir -p "previews/$(dirname "$d")"
  pdftoppm -png -r 60 -f 1 -l 1 -singlefile "$d/main.pdf" "previews/$d"
done
