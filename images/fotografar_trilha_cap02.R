# Fotografa as telas da Trilha para o capítulo 2 (images/trilha_*.png).
#
# 1. Numa sessão do R, abra a Trilha:
#      trilha::run_app(launch.browser = FALSE, port = 4877)
# 2. Em outra sessão, a partir da pasta eapa/:
#      source("images/fotografar_trilha_cap02.R")
#
# Usa o pacote chromote, que conduz um Chrome sem janela.

library(chromote)

endereco <- "http://127.0.0.1:4877"
largura  <- 1360
altura   <- 800

nav <- ChromoteSession$new(width = largura, height = altura)

# Roda um trecho de JavaScript na página e devolve o valor.
js <- function(codigo) nav$Runtime$evaluate(codigo, returnByValue = TRUE)$result$value

# Espera uma condição da página ficar verdadeira; para se ela não vier.
esperar <- function(condicao, segundos = 30) {
  for (i in seq_len(segundos * 5)) {
    if (isTRUE(js(condicao))) return(invisible(TRUE))
    Sys.sleep(0.2)
  }
  stop("A tela não chegou a: ", condicao)
}

# Espera a Trilha terminar o que está fazendo.
assentar <- function() {
  Sys.sleep(0.5)
  esperar("!document.documentElement.classList.contains('shiny-busy')")
  Sys.sleep(0.5)
}

# Clica no primeiro elemento visível com aquele texto.
clicar <- function(texto, seletor) {
  achou <- js(sprintf(
    "(() => { const e = [...document.querySelectorAll('%s')].find(x =>
       x.offsetParent !== null && x.textContent.replace(/\\s+/g, ' ').includes('%s'));
       if (!e) return false; e.click(); return true; })()", seletor, texto))
  if (!isTRUE(achou)) stop("Não achei na tela: ", texto)
  assentar()
}

# Abre uma tela pelo nome que ela tem no menu.
abrir_tela <- function(nome) {
  achou <- js(sprintf(
    "(() => { const e = [...document.querySelectorAll('.dropdown-item')].find(x =>
       x.textContent.trim() === '%s'); if (!e) return false; e.click(); return true; })()", nome))
  if (!isTRUE(achou)) stop("Não achei no menu: ", nome)
  assentar()
}

# Grava a foto, sem os avisos passageiros do canto da tela.
fotografar <- function(nome) {
  if (nome != "menu") js("document.activeElement.blur()")
  js("document.querySelectorAll('.shiny-notification').forEach(x => x.style.display = 'none')")
  nav$screenshot(file.path("images", paste0("trilha_", nome, ".png")), selector = "html",
                 cliprect = c(0, 0, largura, altura), scale = 1.5)
}

nav$go_to(endereco)
esperar("!!(window.Shiny && Shiny.setInputValue && document.querySelector('.dropdown-item'))")
assentar()

clicar("Testes paramétricos", "#main_navbar > li > a")
fotografar("menu")

abrir_tela("Importar dados")
js("document.querySelector('input[name=data_source][value=package]').click()")
assentar()
js("document.querySelector('#package_dataset').selectize.setValue('bagre_racao_isoproteica'); true")
assentar()
fotografar("importar")

abrir_tela("ANOVA de um fator")
js("$('#anova-custom_label_x').val('Ração').trigger('change');
    $('#anova-custom_label_y').val('Peso médio final (g)').trigger('change'); true")
assentar()
js("Shiny.setInputValue('anova-executar_analise', Date.now(), {priority: 'event'}); true")
esperar("document.body.innerText.includes('Narrativa automática')")
assentar()
fotografar("anova")

clicar("2. Adicionar ao Projeto R", ".nav-link")
clicar("Adicionar Novo Resultado", "button")
abrir_tela("Montar o Projeto R")
clicar("4. Saída planejada", ".nav-link")
fotografar("projeto")

nav$close()
