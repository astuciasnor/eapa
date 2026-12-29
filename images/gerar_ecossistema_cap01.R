# Desenha a figura do ecossistema do capítulo 1 (images/ecossistema-trilha.png).
# Rode a partir da pasta eapa/:  source("images/gerar_ecossistema_cap01.R")

library(ggplot2)
library(grid)

navy <- "#0F3B5F"; teal <- "#2E7D8F"; seafoam <- "#62B6B7"
amber <- "#E89B3C"; coral <- "#E76F51"

# Uma linha por cartão: o centro, a cor da borda, o nome e o que ele faz.
cartoes <- data.frame(
  x     = c(15, 50, 85, 50),
  y     = c(38, 38, 38, 8),
  cor   = c(amber, teal, seafoam, coral),
  nome  = c("Este livro", "", "ClaRa", "Projeto R"),
  texto = c("explica cada análise,\nda pergunta à conclusão",
            "faz a análise na tela,\npor cliques",
            "faz as contas em R,\nem português, e traz\nos dados",
            "é o que você leva: a planilha, o código\ncomentado e o relatório, que vira Word")
)
meia_largura <- c(13, 15, 13, 24)
meia_altura  <- c(11, 11, 11, 7)

# Uma linha por seta; a ponta dupla é desenhada com ends = "both".
seta <- function(x, y, xend, yend, ends = "last") {
  annotate("segment", x = x, y = y, xend = xend, yend = yend,
           colour = navy, linewidth = 0.9,
           arrow = arrow(length = unit(3, "mm"), type = "closed", ends = ends))
}
rotulo <- function(x, y, texto, hjust = 0.5) {
  annotate("text", x = x, y = y, label = texto, colour = navy,
           size = 3.5, fontface = "italic", lineheight = 0.95, hjust = hjust)
}

logo <- rasterGrob(png::readPNG("images/logo_trilha.png")[80:430, 60:980, ],
                   interpolate = TRUE)

figura <- ggplot(cartoes) +
  geom_rect(aes(xmin = x - meia_largura, xmax = x + meia_largura,
                ymin = y - meia_altura, ymax = y + meia_altura),
            fill = "white", colour = cartoes$cor, linewidth = 1.3) +
  geom_text(aes(x = x, y = y + meia_altura - 4, label = nome),
            colour = navy, fontface = "bold", size = 6) +
  geom_text(aes(x = x, y = y - 3, label = texto),
            colour = "#33424F", size = 3.9, lineheight = 1) +
  annotation_custom(logo, xmin = 39, xmax = 61, ymin = 39, ymax = 48) +
  seta(28.8, 38, 34.2, 38, ends = "both") + rotulo(31.5, 43.5, "mesmas\nanálises") +
  seta(71.2, 38, 65.8, 38)                + rotulo(68.5, 43.5, "funções\ne dados") +
  seta(50, 26.2, 50, 15.8)                + rotulo(52, 21, "escreve", hjust = 0) +
  seta(85, 26.2, 75.2, 10)                + rotulo(82.5, 17, "roda dentro dele", hjust = 0) +
  coord_equal(xlim = c(0, 100), ylim = c(0, 50), expand = FALSE) +
  theme_void() +
  theme(plot.background = element_rect(fill = "white", colour = NA))

ggsave("images/ecossistema-trilha.png", figura, device = ragg::agg_png,
       width = 24, height = 12, units = "cm", dpi = 250)
