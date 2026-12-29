# Desenha o esquema das quatro áreas do RStudio (images/rstudio-areas.png).
# Rode a partir da pasta eapa/:  source("images/gerar_rstudio_cap02.R")

library(ggplot2)

navy <- "#0F3B5F"; teal <- "#2E7D8F"; seafoam <- "#62B6B7"
amber <- "#E89B3C"; coral <- "#E76F51"

# Uma linha por área: os cantos, a cor, o nome e o que se faz ali.
areas <- data.frame(
  xmin = c(1, 1, 51, 51), xmax = c(49, 49, 99, 99),
  ymin = c(31, 1, 31, 1), ymax = c(59, 29, 59, 29),
  cor   = c(amber, coral, teal, seafoam),
  nome  = c("1. Editor", "2. Console", "3. Environment", "4. Files, Plots, Help"),
  texto = c("o código que você guarda\nnum arquivo",
            "o R de verdade: você pede\ne ele responde",
            "o que o R tem na memória:\ndados e resultados",
            "os arquivos da pasta,\nas figuras e a ajuda")
)
areas$x <- (areas$xmin + areas$xmax) / 2
areas$y <- (areas$ymin + areas$ymax) / 2

figura <- ggplot(areas) +
  geom_rect(aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax, colour = cor),
            fill = "white", linewidth = 1.4) +
  geom_rect(aes(xmin = xmin, xmax = xmax, ymin = ymax - 7, ymax = ymax, fill = cor), alpha = 0.22) +
  geom_text(aes(x = xmin + 2, y = ymax - 3.5, label = nome),
            hjust = 0, fontface = "bold", colour = navy, size = 5.2) +
  geom_text(aes(x = x, y = y - 3.5, label = texto), colour = "#2F3E4A", size = 4.8, lineheight = 1.05) +
  scale_colour_identity() +
  scale_fill_identity() +
  coord_cartesian(xlim = c(0, 100), ylim = c(0, 60), expand = FALSE) +
  theme_void()

ggsave("images/rstudio-areas.png", figura, width = 8, height = 4.4, dpi = 200, bg = "white")
