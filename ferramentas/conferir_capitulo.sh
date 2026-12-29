#!/usr/bin/env bash
# Gera um capítulo em HTML, num arquivo só, sem tocar na pasta docs/ (o site).
# Trabalha numa cópia do livro, numa pasta temporária.
#
#   bash ferramentas/conferir_capitulo.sh capitulos/capitulo01/intro.qmd <pasta de saída>
#
# Para usar pacotes de uma biblioteca à parte, defina R_LIBS antes de chamar.
set -euo pipefail

capitulo="$1"
saida="$(mkdir -p "$2" && cd "$2" && pwd)"
livro="$(cd "$(dirname "$0")/.." && pwd)"
export QUARTO_R="${QUARTO_R:-C:/R/R-4.6.2/bin}"
quarto="${QUARTO:-/c/R/RStudio/resources/app/bin/quarto/bin/quarto.exe}"

copia="$(mktemp -d)"
trap 'rm -rf "$copia"' EXIT
cp -r "$livro"/{_quarto.yml,custom.scss,apa.csl,references.bib,images,capitulos,index.qmd,summary.qmd,cover.typ,estilo-typst.typ} "$copia"/

cd "$copia"
"$quarto" render "$capitulo" --to html -M embed-resources:true
html="${capitulo%.qmd}.html"
cp "docs/$html" "$saida/"
echo "Pronto: $saida/$(basename "$html")"
