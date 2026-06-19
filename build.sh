#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/CV"

pdflatex -interaction=nonstopmode -halt-on-error main.tex
pdflatex -interaction=nonstopmode -halt-on-error main.tex

rm -f main.aux main.log main.out

ls -la main.pdf