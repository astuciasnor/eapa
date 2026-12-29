# Plano do livro

Aprovado pelo professor em 29/12/2026 (sessão 28). O livro segue a V1 congelada: **Trilha 1.0.0** e **ClaRa 0.46.0**.
Nomes de telas e de funções são os delas, e não o contrário. O plano da Trilha está em `TRILHA/docs/PLANO_V1.md`.

## A ordem

Um capítulo por sessão, na ordem do leitor. São 21: os 16 que já existiam e 5 novos, cada um no seu lugar.
**A sessão leva o nome do capítulo:** "Cap. 02: Ambiente computacional" (pedido do professor, 29/12/2026). A última é a
"Fechamento". O número é a
posição do capítulo no livro. As pastas não mudam de número; a ordem de leitura é a do `_quarto.yml`.

| Cap. | Pasta | Capítulo | O que muda | Situação |
|---|---|---|---|---|
| 01 | `capitulo01` | Introdução | Trilha, ClaRa, Projeto R e uma ANOVA de três jeitos | **pronto** |
| 02 | `capitulo02` | Ambiente computacional | Instalador da Trilha, sem Rtools; tour pela tela; sai a CatalyseR | **pronto** |
| 03 | `capitulo03` | Organização de projetos | O Projeto R de hoje: `R/analise.R` e um só QMD | **pronto** |
| 04 | `capitulo06` | Planejando a pesquisa | Entram transversal, longitudinal, gradiente, impacto, monitoramento, quanto amostrar e 3 × 3 | próxima |
| 05 | `capitulo05` | Preparando os dados | Base Compartilhada, Bases Derivadas, ordem das categorias; a limpeza da pescada-amarela, que saiu do Cap. 03 | |
| 06 | `capitulo04` | Exploração | Telas atuais, `descrever_variaveis()` | |
| 07 | `capitulo17` (novo) | **A.** Da amostra à conclusão | Intervalo de confiança, valor de *p*, erros e poder, com o Laboratório de conceitos | |
| 08 | `capitulo07` | Uma e duas amostras | Entram *t* de uma amostra, *t* pareado e variâncias | |
| 09 | `capitulo08` | Não paramétricos | Entram Wilcoxon pareado e Friedman; o qui-quadrado sai para o B | |
| 10 | `capitulo09` | ANOVA de um fator | Entra Welch com Games-Howell | |
| 11 | `capitulo18` (novo) | **C.** Blocos e dois fatores | DBC, DQL, fatorial e parcelas subdivididas | |
| 12 | `capitulo19` (novo) | **D.** Outras ANOVAs | Doses, subamostras, medidas repetidas e ANCOVA | |
| 13 | `capitulo20` (novo) | **B.** Proporções | Uma, duas, aderência, independência e McNemar | |
| 14 | `capitulo10` | Correlação | O qui-quadrado sai para o B | |
| 15 | `capitulo11` | Regressão linear | Retas por grupo e tendência no tempo | |
| 16 | `capitulo21` (novo) | **E.** Outros modelos | Múltipla, superfície de resposta, logística binária, Poisson e binomial negativa | |
| 17 | `capitulo12` | Curvas | As seis curvas; a logística binária sai para o E | |
| 18 | `capitulo13` | Multivariada | Entram k-means, PCoA, NMDS e PERMANOVA | |
| 19 | `capitulo14` | Gráficos | Os gráficos da ClaRa, com o `ggplot2` por trás | |
| 20 | `capitulo15` | Mapas | Trocar o nome da ferramenta e os dados | |
| 21 | `capitulo16` | Relatórios | Um só QMD, que vira Word; sai a estrutura de dois documentos | |
| Fechamento | `index.qmd`, `summary.qmd` | Prefácio e considerações finais | E o livro inteiro: HTML, PDF e conferência geral | |

O capítulo novo só entra no `_quarto.yml` quando ficar pronto. Os capítulos 11 e 12 têm muito assunto: se não couber em uma sessão,
divide-se em duas, sem apertar o texto.

## Os dados

O livro usa `carregar_dados("nome")`, da ClaRa. O EAPADados sai, capítulo por capítulo.

| No livro, hoje | Na ClaRa | Atenção |
|---|---|---|
| `isoproteica_bagre` | `bagre_racao_isoproteica` | Os mesmos números |
| `biometria_caranguejos` | `caranguejos_biometria` | As mesmas 993 linhas; colunas com outros nomes |
| `artemia` (14 linhas) | `artemia_racao` (20 linhas) | Os números do texto mudam |
| `walleye_erie` | `cowichan_amostragem` ou `pinguins` | Outros dados: reescrever o exemplo |
| `captura_petrechos` | não há | Capítulos 8 e 14: escolher outro conjunto |
| `estacoes_ictiofauna` | não há | Capítulo 15; é um conjunto inventado: decidir com o professor |
| os demais | mesmo nome | `captura_pescada_amarela`, `treino_coletas`, `treino_desembarque`, `peixes_nutricao_portugal`, `cangulo_crescimento`, `pinguins`, `aquicultura_br` |

## A rotina de uma sessão

0. **Onde abrir:** no Claude Code, na pasta `eapa/`. A Trilha e a ClaRa estão ao lado, em `../TRILHA/` e `../ClaRa/`, só para
   consulta. As memórias das sessões da Trilha não aparecem aqui; o que importa está neste plano.
1. Renomear a sessão ("Cap. NN: Título"), abrir limpo (`git status` em `eapa/`) e ler este plano.
2. Ler o capítulo atual, a tela da Trilha e a ajuda da função na ClaRa.
3. Reescrever com a voz da skill `redacao-eapa` (a cópia corrigida está em `../APOIO/redacao-eapa/SKILL.md`).
4. Conferir todo número do texto contra a saída. Mostrar o R comum uma vez por análise.
5. Gerar só o capítulo, sem tocar em `docs/`, e olhar a página no computador e no celular:
   `bash ferramentas/conferir_capitulo.sh capitulos/capitulo01/intro.qmd <pasta>`
6. Commit, uma linha no andamento e o prompt da sessão seguinte.

- Responder sempre em português do Brasil. Não oferecer arquivar as sessões: a sequência fica inteira na lateral.
- R do professor: `C:/R/R-4.6.2`. O Quarto é o do RStudio, em `C:/R/RStudio`. Se a `clara` instalada for antiga, instalar a
  0.46.0 numa biblioteca temporária e passá-la em `R_LIBS`.
- O envio ao GitHub é por SSH: `git push git@github-pessoal:astuciasnor/eapa.git main`.
- O código tem de rodar com a `clara` 0.46.0. Confira com `packageVersion("clara")`.
- Livro inteiro, site e envio ao GitHub: só com o sim do professor.
- Erro da Trilha ou da ClaRa se anota aqui, para a 1.0.1. Não se conserta na sessão do livro.

## Para a 1.0.1

Achados no Cap. 02 (29/12/2026), todos pequenos:

- **Nome do botão.** A Ajuda (tópicos 1 e 10) e o cartão "Relatório e Projeto R" mandam clicar em "Adicionar ao Projeto R". Esse é o
  nome da aba; o botão se chama "Adicionar Novo Resultado".
- **Importar dados, em janela de 1280 px.** O campo "Buscar" da tabela sai cortado à direita. Com 1360 px, cabe.
- **Tela de abertura.** Sobra um espaço antes da vírgula em "muitas formas , sem mudar a planilha original".
- **Instalador.** O último passo manda baixar o Quarto em quarto.org quando não o encontra, "p/ exportar .docx". O Quarto já vem com o
  RStudio, e a Trilha não gera o Word. O aviso pode confundir o aluno.

Achados no Cap. 03 (29/12/2026), no Projeto R baixado da Trilha 1.0.0:

- **`imagens/LEIA-ME.txt` ensina um caminho que não funciona.** O exemplo é `![](imagens/minha_foto.jpg)`. O relatório está em
  `relatorios/`, e o Quarto procura a partir dele: o Word sai sem a foto. O certo é `../imagens/minha_foto.jpg` (testado). O texto está em
  `exportacao_comunicacao.R`, perto da linha 7926. Consertado isso, tirar do Cap. 03 o aviso "A imagem não apareceu?".
- **Carimbo.** O roteiro traz "C 102,5", mas a tabela do R, ao lado, mostra `102.`, porque o *tibble* encurta. O aluno que confere
  acha que deu diferente. O Cap. 03 explica; se o roteiro mudar, rever o capítulo.
- **README do projeto.** Manda instalar "R, RStudio e Quarto", mas o Quarto já vem com o RStudio. E fala em "dispersão dos
  indivíduos", quando a observação pode ser uma gaiola.

## A conferir com o professor

- **Capítulo 1.** O texto diz "o botão **Adicionar ao Projeto R** o guarda". Na tela, isso é uma aba, e o botão é "Adicionar Novo
  Resultado". Acertar no Fechamento, conforme o nome que ficar na 1.0.1.
- **Capa.** O eixo diz "Comprimento (cm)" e vai até 1000, para peixes de até 450 g. Mil centímetros são dez metros: talvez
  seja mm.
- **Capítulo 9.** O texto diz cinco gaiolas por ração, com a fuga dos peixes de uma da C. A ficha da ClaRa avisa que as
  fontes divergem entre quatro gaiolas e cinco réplicas. Conferir na Tabela 7.4 de Bhujel (2011).
- **Citação da Trilha e da ClaRa.** Falta decidir como citá-las no `references.bib`.

## Arquivos parados

Ficam onde estão, até a arrumação geral das pastas:

- `capitulos/_stage/` e `capitulos/backlog/`: rascunhos antigos, fora do livro.
- `capitulos/capitulo04/estatistica_descritiva.qmd` e `probabilidades.qmd`: fora do livro; ver no Cap. 07.
- `images/ecossistema-eapa.png`: a figura antiga do capítulo 1, trocada por `ecossistema-trilha.png`.
- `images/catalyser_interface.png`, `images/logo_catalyser.png` e `capitulos/capitulo02/prompt_imagem_ferramentas.md`: eram do
  capítulo 2 antigo; nenhum capítulo usa.
- `images/pipeline_tratamento_dados.png`: nenhum capítulo usa; ver no Cap. 05.
- `capitulos/capitulo03/prompt_imagem_estrutura.md`: era da figura antiga do capítulo 3. A nova sai de `images/gerar_estrutura_cap03.R`.
- O capítulo 3 antigo tinha a limpeza da pescada-amarela, os formatos `.rds` e Parquet e a tabela de comandos de leitura. Para reaproveitar
  no Cap. 05: `git show 2139299:capitulos/capitulo03/organizacao_projetos_leitura_dados.qmd`.
- `docs/` e `index.typ`: o PDF é antigo e será refeito no Fechamento. As saídas de julho que estavam sem commit foram
  guardadas em `APOIO/temp/livro-saidas-2026-07/`, na pasta-mãe.

## Andamento

- **29/12/2026, Cap. 01** (feito como sessão 28 da Trilha). Plano aprovado. Os textos de julho a setembro foram guardados num commit. Capítulo 1 reescrito,
  com figura nova (`images/gerar_ecossistema_cap01.R`), e gerado em HTML com a `clara` 0.46.0, sem aviso nem erro.

- **29/12/2026, Cap. 02.** Capítulo 2 reescrito pelo caminho do instalador dos alunos, sem Rtools e sem EAPADados. Quatro fotos novas, da
  Trilha 1.0.0 (`images/fotografar_trilha_cap02.R`, que serve de modelo para fotografar outras telas), e o esquema do RStudio
  (`images/gerar_rstudio_cap02.R`). Gerado em HTML com a `clara` 0.46.0 e olhado no computador e no celular. O instalador não foi rodado
  do zero numa máquina limpa; só se conferiu que o do GitHub é igual ao da pasta.

- **29/12/2026, Cap. 03.** Capítulo 3 reescrito em torno do Projeto R dos bagres, baixado da Trilha 1.0.0 e rodado: o roteiro e o Render
  terminaram sem erro. Também foram provados, em cópias, a foto em `imagens/`, o Render com o Word aberto, o vigia `stopifnot()` e o erro do
  `here` fora do projeto. Figura das pastas refeita e uma nova, com o Word (`images/gerar_relatorio_cap03.R`). Gerado em HTML e olhado no
  computador e no celular. No `custom.scss`, o endereço longo das referências agora quebra no celular. O clique em Render, dentro do
  RStudio, não foi feito: usou-se o mesmo Quarto, pela linha de comando.

## Prompt da próxima sessão

```text
Cap. 04: Planejando a pesquisa
Antes de tudo, renomeie esta sessão para exatamente "Cap. 04: Planejando a pesquisa".

Estamos na pasta eapa/, a do livro. Leia PLANO_LIVRO.md e siga a rotina de uma sessão.
Para a voz do livro, use ../APOIO/redacao-eapa/SKILL.md. Os capítulos 1, 2 e 3, já prontos, servem de modelo de tom.
A V1 está congelada: Trilha 1.0.0 (../TRILHA) e ClaRa 0.46.0 (../ClaRa). Consulte as duas, mas não mude nada nelas.

1. Reescreva o capítulo 4 do livro, que está em capitulos/capitulo06/planejando_sua_pesquisa.qmd, em torno das telas de
   Planejando sua pesquisa, na Trilha. Abra cada tela antes de descrevê-la.
2. Além dos delineamentos experimentais e da amostragem que já estão lá, entram: transversal, longitudinal, gradiente, impacto,
   monitoramento, quanto amostrar e a superfície 3 × 3. Diga que análise cada delineamento indica, com o nome do menu
   (../TRILHA/inst/app/modules/planejamento_analises.R).
3. A ideia central é a unidade: quem é réplica de quê. A coluna "em quem você vai medir", do exercício 1 do capítulo 1, volta aqui.
4. Tire a CatalyseR e o EAPADados do texto e das figuras. Para fotografar telas, o modelo é images/fotografar_trilha_cap02.R.
5. Se não couber com calma numa sessão, proponha a divisão antes de escrever.
6. Gere só este capítulo em HTML e confira. Não gere o livro inteiro nem publique o site sem me perguntar.

Achou erro na Trilha ou na ClaRa? Anote no plano, para a 1.0.1. Não conserte nesta sessão.

Tudo em português do Brasil, em frases curtas.

Para fechar: o capítulo pronto, commits, plano do livro atualizado e o prompt da sessão seguinte.
```
