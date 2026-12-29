# Desenha a figura das pastas do capítulo 3 (images/estrutura_projeto.png).
# Mostra o Projeto R que a Trilha 1.0.0 baixa: a ANOVA dos bagres.
# Rode a partir da pasta eapa/:  source("images/gerar_estrutura_cap03.R")

library(ggplot2)

navy <- "#0F3B5F"; teal <- "#2E7D8F"; seafoam <- "#62B6B7"
amber <- "#E89B3C"; coral <- "#E76F51"; cinza <- "#33424F"

# Uma linha por item, de cima para baixo.
itens <- data.frame(
  nome   = c("anova_peso.Rproj", "README.md", "dados/", "R/", "imagens/",
             "relatorios/", "saida/"),
  serve  = c("Abre o projeto no RStudio", "Explica o projeto e como rodar",
             "Guarda a planilha original", "Guarda o roteiro, para estudar",
             "Recebe as suas fotos e esquemas", "Guarda o relatório, que vira Word",
             "Recebe o que o código produz"),
  dentro = c("comece por aqui", "o mapa da pasta", "bagre_racao_isoproteica.xlsx",
             "analise.R", "um LEIA-ME, até você usar", "relatorio.qmd e três arquivos de apoio",
             "tabelas, figuras e o Word"),
  cor    = c(navy, navy, amber, teal, seafoam, coral, "white"),
  pasta  = c(FALSE, FALSE, TRUE, TRUE, TRUE, TRUE, TRUE)
)
itens$y     <- 7:1
itens$borda <- ifelse(itens$nome == "saida/", "#7D8B97", itens$cor)
itens$traco <- ifelse(itens$nome == "saida/", "22", "solid")
pastas   <- itens[itens$pasta, ]
arquivos <- itens[!itens$pasta, ]

figura <- ggplot() +
  # a pasta do projeto e o tronco da árvore
  annotate("segment", x = 2, xend = 2, y = 7.62, yend = 1, colour = "#9AA9B4", linewidth = 0.8) +
  annotate("segment", x = 2, xend = 4, y = 7:1, yend = 7:1, colour = "#9AA9B4", linewidth = 0.8) +
  annotate("rect", xmin = 0.6, xmax = 2, ymin = 8.1, ymax = 8.3, fill = navy) +
  annotate("rect", xmin = 0.6, xmax = 3.8, ymin = 7.62, ymax = 8.18, fill = navy) +
  annotate("text", x = 4.6, y = 7.95, label = "anova_peso/", hjust = 0,
           colour = navy, fontface = "bold", size = 5.6) +
  annotate("text", x = c(27, 59), y = 7.95, label = c("Para que serve", "O que há dentro"),
           hjust = 0, colour = navy, fontface = "bold", size = 5) +
  # as linhas da tabela
  annotate("segment", x = 27, xend = 97, y = 7.5, yend = 7.5, colour = navy, linewidth = 0.8) +
  annotate("segment", x = 27, xend = 97, y = 6:1 + 0.5, yend = 6:1 + 0.5, colour = "#DCE3E8") +
  # os ícones: pasta com aba, arquivo em pé
  geom_rect(data = pastas, aes(xmin = 4, xmax = 5.3, ymin = y + 0.18, ymax = y + 0.33),
            fill = pastas$cor, colour = pastas$borda, linetype = pastas$traco) +
  geom_rect(data = pastas, aes(xmin = 4, xmax = 7, ymin = y - 0.27, ymax = y + 0.22),
            fill = pastas$cor, colour = pastas$borda, linetype = pastas$traco) +
  geom_rect(data = arquivos, aes(xmin = 4.5, xmax = 6.5, ymin = y - 0.32, ymax = y + 0.32),
            fill = "white", colour = navy, linewidth = 0.8) +
  annotate("text", x = 5.5, y = 7:6, label = c("R", "i"), colour = navy,
           fontface = "bold", size = 4) +
  # os textos
  geom_text(data = itens, aes(x = 8, y = y, label = nome), hjust = 0,
            colour = navy, fontface = "bold", size = 4.8) +
  geom_text(data = itens, aes(x = 27, y = y, label = serve), hjust = 0,
            colour = cinza, size = 4.6) +
  geom_text(data = itens, aes(x = 59, y = y, label = dentro), hjust = 0,
            colour = cinza, size = 4.6) +
  annotate("text", x = 8, y = 0.62, label = "nasce quando você roda", hjust = 0,
           colour = "#5B6975", fontface = "italic", size = 3.8) +
  coord_cartesian(xlim = c(0, 98), ylim = c(0.4, 8.4), expand = FALSE) +
  theme_void() +
  theme(plot.background = element_rect(fill = "white", colour = NA))

ggsave("images/estrutura_projeto.png", figura, device = ragg::agg_png,
       width = 26, height = 12, units = "cm", dpi = 250)
