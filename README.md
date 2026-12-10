# Radar Semanal

Radar semanal de notícias de tecnologia: **IA, desenvolvimento, software e UI/UX**. As pautas saem do X (Twitter) e de artigos que o pessoal compartilha, e viram um ranking e um deck de slides para a apresentação de quarta à tarde na empresa.

**Slides no ar:** https://matbentes.github.io/radar-semanal/

## Como funciona

- **Incremental, duas rodadas por dia (9h e 18h, horário de Manaus).** Cada rodada só acrescenta o que é novo no arquivo da semana, sem refazer o que já estava lá.
- **Fechamento.** Na rodada de terça às 18h o ranking é fechado e o deck fica pronto para revisão. A rodada de quarta às 9h ainda pode encaixar alguma notícia quente antes da apresentação à tarde.
- **Nota de 0 a 10.** Cada pauta recebe uma nota. Só as pautas com **nota acima de 8** viram slide. O resto fica na seção *Reserva* do arquivo da semana, com um resumo de uma linha. A nota deriva de três **subnotas** (ver abaixo).
- **Termômetro de tempo.** Cada pauta é marcada como curta (~2 min), média (~5 min) ou longa (10 min ou mais), e com quantos slides ela rende. Isso serve só para medir o tamanho da apresentação, **não é critério de descarte**. O topo do arquivo mostra o total da semana, tipo "8 pautas, uns 35 min, 14 slides".
- **Filtro.** Só conteúdo de iniciante é descartado.
- **Fontes.** Além de X e artigos, canais de YouTube aprovados pelo Mateus entram como fonte (ver "YouTube" abaixo). Todo link mandado pelo Mateus registra a fonte em [`fontes.md`](fontes.md). Fontes boas ganham reputação, fontes fracas ficam dormentes e novas fontes descobertas por reposts só entram com o ok do Mateus.
- **Slides.** O deck é escrito em Markdown com [Marp](https://marp.app/). A cada push na `main`, um GitHub Action gera HTML e PDF e publica no GitHub Pages.

## Estrutura

```
.
├── README.md                  # este arquivo
├── CONTRIBUTING-bot.md        # regras para o bot que atualiza o repo
├── fontes.md                  # fontes monitoradas e reputação
├── semanas/
│   ├── 2026-12-16.md          # uma semana por arquivo, nome = data da quarta da apresentação
│   └── 2026-12-16-lideranca.md # texto pronto pra mandar pra liderança aprovar as pautas
├── slides/
│   ├── tema.css               # tema escuro do Marp (deck da semana e decks por pauta)
│   ├── tema-apresentacao.css  # tema claro dos decks de apresentação completa
│   ├── 2026-12-16.md          # deck completo da semana (Marp)
│   └── 2026-12-16/
│       ├── 01-<slug>.md       # deck curto (resumo, 4 slides) de uma pauta (nota > 8)
│       ├── combinado-*.md     # deck combinado gerado sob demanda
│       └── apresentacao/
│           └── 01-<slug>.md   # apresentação completa (~10 slides), só depois da aprovação
├── scripts/
│   ├── gerar-index.sh         # gera o index do Pages
│   ├── juntar-decks.sh        # junta decks de pauta num deck combinado
│   ├── transcricao.sh         # transcrição de um vídeo do YouTube, com minutagem (cache fora do repo)
│   ├── vtt2txt.py             # limpa VTT ou JSON de transcrição para [mm:ss] texto
│   └── frame.sh               # tira 1 frame de um vídeo num segundo exato
├── templates/
│   └── semana.md              # modelo para criar a próxima semana
└── .github/workflows/
    └── pages.yml              # gera os decks e publica no Pages
```

## Subnotas e nota final

Toda pauta (de vídeo, X ou artigo) recebe três subnotas de 0 a 10, mostradas numa linha no arquivo da semana:

| Subnota | O que mede |
|---|---|
| **Substância** | hype x substância: 10 = dado, método e fonte primária; 0 = promessa e marketing |
| **Boas práticas** | alinhamento com boas práticas consolidadas de engenharia de software (testes, revisão, segurança, observabilidade, dono do código) |
| **Adoção** | adoção realista: 10 = uma empresa comum adota na semana; 0 = nicho ou específico demais |

**Nota final** = `0,6 × base + 0,4 × média das subnotas`, arredondada para o 0,5 mais próximo, onde **base** é a média de relevância, novidade e "dá pra mostrar". Só nota final acima de 8 vira slide. Exemplo da linha: `Subnotas: substância 8 · boas práticas 9 · adoção 8 (média 8,3). Base 9,0 → nota final 8,5.`

## YouTube

Canais aprovados pelo Mateus ficam em [`fontes.md`](fontes.md) com tipo `youtube`. Processo:

1. **Descoberta barata** pelo RSS do canal (`https://www.youtube.com/feeds/videos.xml?channel_id=...`, só os 15 últimos) ou `yt-dlp --flat-playlist` na aba de vídeos para ir mais longe.
2. **Pré-filtro** por título, descrição (capítulos) e duração. Teto de **3 a 5 transcrições por semana**.
3. **Transcrição:** `bash scripts/transcricao.sh <video_id>` imprime `[mm:ss] texto` e guarda em cache em `~/.cache/radar-semanal/transcricoes/` (fora do repo). Se o YouTube bloquear a legenda (429 ou bot check), o script **não usa cookies**; para palestras do AI Engineer ele cai para a transcrição oficial publicada em `ai.engineer/talks/<id>` e avisa na saída. Sem essa alternativa, ele só reporta o bloqueio.
4. **Trecho confuso ou slide:** `bash scripts/frame.sh <video_id> <segundos>` baixa só um trecho curto e salva 1 JPEG em `~/.cache/radar-semanal/frames/`.
5. **Citação com minutagem:** todo ponto vindo de vídeo leva link `https://youtu.be/<id>?t=SEGUNDOS` (e o `mm:ss` no texto) no arquivo da semana e nos slides.
6. Só entra o que foi dito no vídeo. Números que aparecem apenas no artigo de apoio são marcados como "do artigo".

## Nova semana

Copie `templates/semana.md` para `semanas/AAAA-MM-DD.md`, usando a data da quarta da apresentação, e crie `slides/AAAA-MM-DD.md` a partir do deck da semana anterior.

## Decks por pauta e aprovação da liderança

O deck completo da semana mistura todas as pautas com nota acima de 8. Como às vezes a apresentação usa só 1 ou 2 pautas, e antes disso as pautas precisam da aprovação da liderança, cada pauta com **nota acima de 8** também tem um **deck curto próprio** (2 a 4 slides: capa, o que é, por que importa pra empresa / na prática, contraponto se houver, fontes).

- Deck por pauta: `slides/AAAA-MM-DD/NN-<slug>.md`, publicado em `https://matbentes.github.io/radar-semanal/AAAA-MM-DD/NN-<slug>.html` (e o PDF ao lado).
- O número `NN` segue a ordem do ranking.
- O `index.html` do Pages lista, em cada semana, o deck completo e os decks por pauta, com um link para o texto da liderança.
- Texto para a liderança: `semanas/AAAA-MM-DD-lideranca.md`. Uma linha por pauta (título, por que importa pra empresa, tempo estimado e link do deck individual), com 2 ou 3 extras da Reserva. Curto, pra caber numa mensagem de Slack ou WhatsApp.

### Do resumo à apresentação completa

O deck de 4 slides é só **resumo para a liderança escolher**. O fluxo é:

1. **Resumo (4 slides)** em `slides/AAAA-MM-DD/NN-<slug>.md`, mais o texto da liderança.
2. **A liderança aprova** uma pauta.
3. **O Mateus avisa no chat** qual pauta foi aprovada.
4. **O bot cria a apresentação completa** em `slides/AAAA-MM-DD/apresentacao/NN-<slug>.md`, publicada em `https://matbentes.github.io/radar-semanal/AAAA-MM-DD/apresentacao/NN-<slug>.html` e listada no index em "Decks de apresentação". O resumo não é alterado.

A apresentação completa tem uns 10 a 14 slides (8 a 10 min): capa, contexto, o que é, casos com número, demo ou como testar na prática, como aplicar na empresa, riscos e contrapontos, perguntas e fontes. Toda frase de fala vai como comentário HTML `<!-- -->` (notas do apresentador) em cada slide, todo número tem fonte no rodapé do slide e usa o tema `radar-apresentacao` (`theme: radar-apresentacao` no front matter). Exemplo: [`slides/2026-12-16/apresentacao/01-agent-skills.md`](slides/2026-12-16/apresentacao/01-agent-skills.md).

Pré-visualizar PNGs localmente: `npx -y @marp-team/marp-cli@4 <deck>.md --theme-set slides/tema.css slides/tema-apresentacao.css --html --images png -o /workspace/preview/<pasta>/s.png`.

### Juntar duas pautas num deck combinado

```bash
bash scripts/juntar-decks.sh 2026-12-16 01-agent-skills 04-menos-harness
```

Gera `slides/2026-12-16/combinado-01-agent-skills-04-menos-harness.md`: uma capa com a lista das pautas escolhidas e, depois, os slides de cada pauta na ordem passada. Se o `npx` estiver disponível, também gera HTML e PDF em `_site/2026-12-16/`.

Para publicar o combinado no Pages, faça commit e push desse `.md`. Para só usar localmente, apague o `.md` antes do commit. Os combinados aparecem no index numa seção "Decks combinados", separados dos decks por pauta.
