# Radar Semanal

Radar semanal de notícias de tecnologia: **IA, desenvolvimento, software e UI/UX**. As pautas saem do X (Twitter) e de artigos que o pessoal compartilha, e viram um ranking e um deck de slides para a apresentação de quarta à tarde na empresa.

**Slides no ar:** https://matbentes.github.io/radar-semanal/

## Como funciona

- **Incremental, duas rodadas por dia (9h e 18h, horário de Manaus).** Cada rodada só acrescenta o que é novo no arquivo da semana, sem refazer o que já estava lá.
- **Fechamento.** Na rodada de terça às 18h o ranking é fechado e o deck fica pronto para revisão. A rodada de quarta às 9h ainda pode encaixar alguma notícia quente antes da apresentação à tarde.
- **Nota de 0 a 10.** Cada pauta recebe uma nota. Só as pautas com **nota acima de 8** viram slide. O resto fica na seção *Reserva* do arquivo da semana, com um resumo de uma linha.
- **Termômetro de tempo.** Cada pauta é marcada como curta (~2 min), média (~5 min) ou longa (10 min ou mais), e com quantos slides ela rende. Isso serve só para medir o tamanho da apresentação, **não é critério de descarte**. O topo do arquivo mostra o total da semana, tipo "8 pautas, uns 35 min, 14 slides".
- **Filtro.** Só conteúdo de iniciante é descartado.
- **Fontes.** Todo link mandado pelo Mateus registra a fonte em [`fontes.md`](fontes.md). Fontes boas ganham reputação, fontes fracas ficam dormentes e novas fontes descobertas por reposts só entram com o ok do Mateus.
- **Slides.** O deck é escrito em Markdown com [Marp](https://marp.app/). A cada push na `main`, um GitHub Action gera HTML e PDF e publica no GitHub Pages.

## Estrutura

```
.
├── README.md                  # este arquivo
├── CONTRIBUTING-bot.md        # regras para o bot que atualiza o repo
├── fontes.md                  # fontes monitoradas e reputação
├── semanas/
│   └── 2026-12-16.md          # uma semana por arquivo, nome = data da quarta da apresentação
├── slides/
│   ├── tema.css               # tema escuro do Marp
│   └── 2026-12-16.md          # deck da semana (Marp)
├── templates/
│   └── semana.md              # modelo para criar a próxima semana
└── .github/workflows/
    └── pages.yml              # gera os decks e publica no Pages
```

## Nova semana

Copie `templates/semana.md` para `semanas/AAAA-MM-DD.md`, usando a data da quarta da apresentação, e crie `slides/AAAA-MM-DD.md` a partir do deck da semana anterior.
