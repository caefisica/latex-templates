#!/usr/bin/env bash
# Compiles every template implementation (templates/*/main.tex and
# templates/*/main.typ) and saves one preview PNG per template as
# previews/<name>.png. Requires tectonic or latexmk, typst and pdftoppm.
set -euo pipefail
cd "$(dirname "$0")/.."

find templates -type f \( -name 'main.tex' -o -name 'main.typ' \) | sort | while IFS= read -r f; do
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
    # --root . lets templates import the shared lib/ helpers. The output
    # keeps the .typ suffix so it does not collide with main.pdf.
    *.typ) typst compile --root . "$f" "$d/main.typ.pdf" ;;
  esac
done

# One preview per template: the LaTeX render when both exist (it is the
# reference implementation), the Typst one otherwise.
for d in templates/*/; do
  name=$(basename "$d")
  if [ -f "$d/main.pdf" ]; then pdf="$d/main.pdf"; else pdf="$d/main.typ.pdf"; fi
  mkdir -p previews
  pdftoppm -png -r 60 -f 1 -l 1 -singlefile "$pdf" "previews/$name"
done
