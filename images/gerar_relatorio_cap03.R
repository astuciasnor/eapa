# Monta a figura do Word no capítulo 3 (images/relatorio_word.png): as páginas
# 2 e 3 do relatório que o Projeto R dos bagres gera, lado a lado.
#
# 1. Baixe o Projeto R na Trilha, abra o .Rproj e clique em Render.
# 2. No Word, salve saida/relatorios/relatorio.docx como PDF.
# 3. Aponte o caminho do PDF e rode a partir da pasta eapa/.

library(magick)  # usa também o pacote pdftools

pdf_relatorio <- Sys.getenv("PDF_RELATORIO", "relatorio.pdf")

image_read_pdf(pdf_relatorio, pages = 2:3, density = 130) |>
  image_border("#B8C4CC", "3x3") |>
  image_border("white", "12x0") |>
  image_append() |>
  image_write("images/relatorio_word.png")
