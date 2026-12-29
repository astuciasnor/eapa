# Plano do livro

Aprovado pelo professor em 29/12/2026 (sessão 28). O livro segue a V1 congelada: **Trilha 1.0.0** e **ClaRa 0.46.0**.
Nomes de telas e de funções são os delas, e não o contrário. O plano da Trilha está em `TRILHA/docs/PLANO_V1.md`.

## A ordem

Um capítulo por sessão, na ordem do leitor. São 21: os 16 que já existiam e 5 novos, cada um no seu lugar.
As pastas não mudam de número; a ordem de leitura é a do `_quarto.yml`.

| Sessão | Pasta | Capítulo | O que muda | Situação |
|---|---|---|---|---|
| 28 | `capitulo01` | Introdução | Trilha, ClaRa, Projeto R e uma ANOVA de três jeitos | **pronto** |
| 29 | `capitulo02` | Ambiente computacional | Instalador da Trilha, sem Rtools; tour pela tela; sai a CatalyseR | próxima |
| 30 | `capitulo03` | Organização de projetos | O Projeto R de hoje: `R/analise.R` e um só QMD | |
| 31 | `capitulo06` | Planejando a pesquisa | Entram transversal, longitudinal, gradiente, impacto, monitoramento, quanto amostrar e 3 × 3 | |
| 32 | `capitulo05` | Preparando os dados | Base Compartilhada, Bases Derivadas, ordem das categorias | |
| 33 | `capitulo04` | Exploração | Telas atuais, `descrever_variaveis()` | |
| 34 | `capitulo17` (novo) | **A.** Da amostra à conclusão | Intervalo de confiança, valor de *p*, erros e poder, com o Laboratório de conceitos | |
| 35 | `capitulo07` | Uma e duas amostras | Entram *t* de uma amostra, *t* pareado e variâncias | |
| 36 | `capitulo08` | Não paramétricos | Entram Wilcoxon pareado e Friedman; o qui-quadrado sai para o B | |
| 37 | `capitulo09` | ANOVA de um fator | Entra Welch com Games-Howell | |
| 38 | `capitulo18` (novo) | **C.** Blocos e dois fatores | DBC, DQL, fatorial e parcelas subdivididas | |
| 39 | `capitulo19` (novo) | **D.** Outras ANOVAs | Doses, subamostras, medidas repetidas e ANCOVA | |
| 40 | `capitulo20` (novo) | **B.** Proporções | Uma, duas, aderência, independência e McNemar | |
| 41 | `capitulo10` | Correlação | O qui-quadrado sai para o B | |
| 42 | `capitulo11` | Regressão linear | Retas por grupo e tendência no tempo | |
| 43 | `capitulo21` (novo) | **E.** Outros modelos | Múltipla, superfície de resposta, logística binária, Poisson e binomial negativa | |
| 44 | `capitulo12` | Curvas | As seis curvas; a logística binária sai para o E | |
| 45 | `capitulo13` | Multivariada | Entram k-means, PCoA, NMDS e PERMANOVA | |
| 46 | `capitulo14` | Gráficos | Os gráficos da ClaRa, com o `ggplot2` por trás | |
| 47 | `capitulo15` | Mapas | Trocar o nome da ferramenta e os dados | |
| 48 | `capitulo16` | Relatórios | Um só QMD, que vira Word; sai a estrutura de dois documentos | |
| 49 | `index.qmd`, `summary.qmd` | Prefácio e considerações finais | E o livro inteiro: HTML, PDF e conferência geral | |

O capítulo novo só entra no `_quarto.yml` quando ficar pronto. As sessões 38 e 39 têm muito assunto: se não couber em uma,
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

1. Renomear a sessão, abrir limpo (`git status` em `eapa/`) e ler este plano.
2. Ler o capítulo atual, a tela da Trilha e a ajuda da função na ClaRa.
3. Reescrever com a voz da skill `redacao-eapa` (a cópia corrigida está em `APOIO/redacao-eapa/SKILL.md`).
4. Conferir todo número do texto contra a saída. Mostrar o R comum uma vez por análise.
5. Gerar só o capítulo, sem tocar em `docs/`, e olhar a página no computador e no celular:
   `bash ferramentas/conferir_capitulo.sh capitulos/capitulo01/intro.qmd <pasta>`
6. Commit, uma linha no andamento e o prompt da sessão seguinte.

- O código tem de rodar com a `clara` 0.46.0. Confira com `packageVersion("clara")`.
- Livro inteiro, site e envio ao GitHub: só com o sim do professor.
- Erro da Trilha ou da ClaRa se anota aqui, para a 1.0.1. Não se conserta na sessão do livro.

## Para a 1.0.1

Nada até agora.

## A conferir com o professor

- **Capa.** O eixo diz "Comprimento (cm)" e vai até 1000, para peixes de até 450 g. Mil centímetros são dez metros: talvez
  seja mm.
- **Capítulo 9.** O texto diz cinco gaiolas por ração, com a fuga dos peixes de uma da C. A ficha da ClaRa avisa que as
  fontes divergem entre quatro gaiolas e cinco réplicas. Conferir na Tabela 7.4 de Bhujel (2011).
- **Citação da Trilha e da ClaRa.** Falta decidir como citá-las no `references.bib`.

## Arquivos parados

Ficam onde estão, até a arrumação geral das pastas:

- `capitulos/_stage/` e `capitulos/backlog/`: rascunhos antigos, fora do livro.
- `capitulos/capitulo04/estatistica_descritiva.qmd` e `probabilidades.qmd`: fora do livro; ver na sessão 34.
- `images/ecossistema-eapa.png`: a figura antiga do capítulo 1, trocada por `ecossistema-trilha.png`.
- `images/pipeline_tratamento_dados.png`: nenhum capítulo usa; ver na sessão 32.
- `docs/` e `index.typ`: o PDF é antigo e será refeito na sessão 49. As saídas de julho que estavam sem commit foram
  guardadas em `APOIO/temp/livro-saidas-2026-07/`, na pasta-mãe.

## Andamento

- **29/12/2026, sessão 28.** Plano aprovado. Os textos de julho a setembro foram guardados num commit. Capítulo 1 reescrito,
  com figura nova (`images/gerar_ecossistema_cap01.R`), e gerado em HTML com a `clara` 0.46.0, sem aviso nem erro.

## Prompt da próxima sessão

```text
Sessão 29: O livro, capítulo 2
Antes de tudo, renomeie esta sessão para exatamente "Sessão 29: O livro, capítulo 2".

Leia eapa/PLANO_LIVRO.md e siga a rotina de uma sessão. Para a voz do livro, use APOIO/redacao-eapa/SKILL.md.
O capítulo 1, já pronto, serve de modelo de tom. A V1 está congelada: Trilha 1.0.0 e ClaRa 0.46.0.

1. Reescreva o capítulo 2, "Criação do Ambiente Computacional": R, RStudio, a Trilha e a ClaRa, e um tour pela tela.
   O caminho é o do instalador dos alunos (TRILHA/instalar_trilha.R e TRILHA/como_instalar_trilha.qmd), sem Rtools.
   O Quarto já vem com o RStudio.
2. Troque as figuras da CatalyseR. Tire as fotos da tela na Trilha 1.0.0.
3. Tire o EAPADados do capítulo.
4. Gere só este capítulo em HTML e confira. Não gere o livro inteiro nem publique o site sem me perguntar.

Achou erro na Trilha ou na ClaRa? Anote no plano, para a 1.0.1. Não conserte nesta sessão.

Tudo em português do Brasil, em frases curtas.

Para fechar: o capítulo pronto, commits, plano do livro atualizado e o prompt da sessão seguinte.
```
