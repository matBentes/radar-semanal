# Fontes

Fontes monitoradas pelo radar: perfis do X, blogs e newsletters (RSS quando houver). Todos os RSS foram testados com curl (HTTP 200 e XML válido) e os handles do X conferidos pela API de leitura em 09/12/2026.

## Regras

- Todo link que o Mateus manda registra aqui o autor (perfil do X, blog ou newsletter).
- **Reputação (0 a 10)** sobe quando um item da fonte fica bem no ranking ou é usado na apresentação, e cai quando a fonte só traz ruído.
- Fonte fraca fica **dormente** e deixa de ser checada.
- **Candidatas** descobertas por reposts (uma fonte boa reposta a mesma pessoa duas ou três vezes com coisa de nota alta) só viram **ativas** com o ok do Mateus.
- Cada rodada checa no máximo as **top 20 a 30 fontes** por reputação.
- A mesma notícia em várias fontes vira um tópico só; quanto mais fonte boa falando, maior a nota.

## Lista

| Nome | Tipo | URL ou handle | Tema | Reputação (0-10) | Status | Notas |
|---|---|---|---|---|---|---|
| OpenAI News | rss | https://openai.com/news/rss.xml | IA | 6 | ativa | Anúncios de produto, pesquisa e Codex. Feed grande, filtrar por data. Subiu em 11/12 (18h): GPT-6.3 Astra (8,0, Reserva). |
| Anthropic News | blog | https://www.anthropic.com/news | IA | 5 | ativa | Sem RSS (404 em /news/rss.xml e /rss.xml). Checar a página direto. |
| Claude Developers Blog | rss | https://claude.dev/rss.xml | IA / dev | 5 | ativa | Boas práticas de agentes e harness, com números. |
| Google DeepMind Blog | rss | https://deepmind.google/blog/rss.xml | IA | 6 | ativa | Modelos e pesquisa do Google. Subiu de 5 para 6 em 18/12 (18h): lançamento do Gemini Helium (8,5). |
| GitHub Blog | rss | https://github.blog/feed/ | dev | 5 | ativa | Copilot, segurança, plataforma. Links saem em blog.github.com. |
| Vercel Blog e Changelog | rss | https://vercel.com/atom | dev / IA | 5 | ativa | Atom com blog e changelog. Relatórios de uso de IA em produção. |
| Simon Willison | rss | https://simonwillison.net/atom/everything/ | IA / dev | 5 | ativa | Notas rápidas e práticas sobre LLMs e ferramentas. |
| Hacker News (front page) | rss | https://news.ycombinator.com/rss | dev / geral | 8 | ativa | Termômetro do que a comunidade está lendo. Muito ruído, filtrar. Em 12/12 trouxe o search smuggling (7,0), as notas do TRACE Act e, às 18h, a pauta de IA em matemática (6,5). Em 13/12 (9h) trouxe Safe C/C++ (6,0) e a Web Install API (6,5). Subiu de 5 para 6 em 13/12 (18h): trouxe o apagão do Azure Storage (8,0) e o ensaio do Armin Ronacher (6,0). Em 17/12 (9h) trouxe o Dirty Wrap (8,5), primeira pauta acima de 8 da semana de 23/12. Subiu de 6 para 7 em 18/12 (9h): trouxe a segunda pauta acima de 8 da semana de 23/12 ("Lies, Damned Lies, and AI Benchmarks", 8,5), além de slow-sort (7,0). Subiu de 7 para 8 em 18/12 (18h): trouxe Gemini Helium (8,5) e Muse Glimmer 1.5 (8,5), além de reforço da Redis, GPT-Live-1.2 e LiteRT. Em 19/12 (18h) trouxe o postmortem da 1Password (8,5), Chicane (7,5), codificação por devs cegos (7,0) e o relato do Opus 5.5 em biologia. Em 20/12 (18h) trouxe o vazamento de títulos de chats do Gemini via Punctual (8,5), Mistral 5 Architecture Notes (7,5), Luxir (7,5), bug de 17 anos no macOS (7,0) e análise do pgrust (6,5). |
| The Pragmatic Engineer | rss | https://newsletter.pragmaticengineer.com/feed | dev / carreira | 6 | ativa | Gergely Orosz. Engenharia em empresas grandes e startups. Subiu em 11/12 (software factory e The Pulse). Vários posts são pagos: só dá para ler a introdução. |
| Latent Space | rss | https://www.latent.space/feed | IA | 5 | ativa | AINews diário com resumo do Twitter de IA. Feed pesado. |
| Smashing Magazine | rss | https://www.smashingmagazine.com/feed/ | UI/UX / front-end | 5 | ativa | Artigos longos de design e front-end. Tem posts promocionais. |
| Nielsen Norman Group | rss | https://www.nngroup.com/feed/rss/ | UI/UX | 5 | ativa | Pesquisa de UX. Publica poucos itens por semana. |
| Figma Blog | rss | https://www.figma.com/blog/feed/atom.xml | UI/UX | 5 | ativa | Produto e processo de design. Feed tem histórico enorme. |
| InfoQ | rss | https://feed.infoq.com/ | dev / arquitetura | 6 | ativa | Notícias e apresentações de engenharia. Bom para casos de empresas. Subiu de 5 para 6 em 14/12 (9h): pós-incidente do Microsoft 365 (7,0) e artigo de modernização com agentes que reforça a pauta 8.  Em 20/12 (18h) trouxe o detalhamento de prompt-cache do Copilot Fusion (7,5, Reserva). |
| Cloudflare Blog | rss | https://blog.cloudflare.com/rss/ | dev / segurança | 6 | ativa | Infra, segurança e IA aplicada. Subiu em 11/12 (18h): o guia de P-256/PQ levou a pauta 10 (cripto) para 8,5. |
| Hugging Face Blog | rss | https://huggingface.co/blog/feed.xml | IA | 5 | ativa | Inclui posts da comunidade, qualidade varia. |
| web.dev | rss | https://web.dev/feed.xml | front-end | 5 | dormente | Feed ok, mas último post em 02/10/2026. Reativar se voltar a publicar. |
| @simonw | x | @simonw | IA / dev | 6 | ativa | Simon Willison, ~268 mil seguidores. Handle conferido via API de leitura. Subiu em 11/12: o link post dele levou à pauta 9 (orjson, nota 9,0). |
| @karpathy | x | @karpathy | IA | 5 | ativa | Andrej Karpathy, ~4,5 mi de seguidores. Posta pouco, mas pesa quando posta. |
| @swyx | x | @swyx | IA / dev | 5 | ativa | Latent Space e AI Engineer. Opinião sobre mercado de IA. |
| @GergelyOrosz | x | @GergelyOrosz | dev / carreira | 6 | ativa | Pragmatic Engineer. Bastidores de big techs e startups. Subiu em 11/12: acompanhou o incidente da HashiCorp (pauta 3) e comentou o Linear. |
| @addyosmani | x | @addyosmani | dev / IA | 6 | ativa | Addy Osmani, hoje no Claude Code. Dicas de agentes e front-end. Seguido pelo Mateus. |
| @rauchg | x | @rauchg | dev / IA | 6 | ativa | CEO da Vercel. Anúncios de produto e tendências de web.  Subiu de 5 para 6 em 20/12 (9h): trouxe o alerta da Vercel sobre a CVE-2026-143945 no Node.js 26 (pauta 1, nota 9,0). |
| @AnthropicAI | x | @AnthropicAI | IA | 5 | ativa | Conta oficial. Lançamentos e pesquisa. |
| @GoogleDeepMind | x | @GoogleDeepMind | IA | 6 | ativa | Conta oficial. Lançamentos de modelos. Subiu de 5 para 6 em 18/12 (18h): anúncio do Gemini Helium (8,5). |
| @ClaudeDevs | x | @ClaudeDevs | dev / IA | 6 | ativa | Conta oficial de devs do Claude (~888 mil seguidores). Seguido pelo Mateus. Fonte primária de posts de boas práticas, mas é vendor: cruzar. |
| @theo | x | @theo | dev / web | 3 | dormente | Theo (t3.gg), CEO da T3 Chat. Seguido pelo Mateus. Muito opinião e piada, o conteúdo útil costuma estar no post citado. Caiu de 6 para 5 em 11/12 (18h): 13 posts de hype sobre o GPT-6.3 Astra em poucas horas, sem dado. Caiu de 5 para 4 em 12/12 (9h): mais uma noite de hype e meme sobre o Astra; o único post com conteúdo (teste com tarefas reais) não publica dados. Se cair de novo, fica dormente. Caiu de 4 para 3 e ficou dormente em 13/12 (9h): mais uma noite de hype do Astra e memes, sem pauta. Reativar se o Mateus pedir. |
| @poteto | x | @poteto | dev / IA | 4 | ativa | Perfil pessoal (~417 mil seguidores). Seguido pelo Mateus. Post enviado era meme sem conteúdo técnico e em 11/12 vieram mais memes e uma sátira em QR code ("software factories as code"); caiu de 6 para 5. A palestra dela no AI Engineer segue sendo conteúdo bom (review proof). Caiu de 5 para 4 em 14/12 (9h): só memes e reposts. Se cair de novo, fica dormente. |
| @WillDobrev | x | @WillDobrev | IA / dev (PT-BR) | 3 | dormente | Perfil em português sobre IA, agentes e carreira (~5 mil seguidores). Seguido pelo Mateus. Post enviado era só uma pergunta. Caiu de 6 para 5 em 12/12 (9h): virou sobretudo enquete e opinião curta, sem link nem dado. Caiu de 5 para 4 em 13/12 (9h): seguem enquetes e opinião curta; único post com dado repassava teste já na Reserva. Caiu de 4 para 3 e ficou dormente em 13/12 (18h): ~30 posts no dia, quase todos enquete e opinião curta, e um boato de modelo sem fonte; nenhum vira pauta. Reativar se o Mateus pedir. |
| @guilippert_v4 | x | @guilippert_v4 | dev / IA (PT-BR) | 3 | dormente | Guilherme Lippert, CPTO da V4 Company (~2 mil seguidores). Seguido pelo Mateus. Relatos de observação própria, nem sempre confirmados; em 11/12 só dicas curtas de UX e papo de boatos de modelo, sem pauta. Caiu de 6 para 5. Caiu de 5 para 4 em 12/12 (9h): ~25 posts em uma noite, quase todos meme ou hype do Astra, nenhum vira pauta. Caiu de 4 para 3 e ficou dormente em 13/12 (9h): ~15 posts de hype e opinião do Astra, nenhum vira pauta. Reativar se o Mateus pedir. |
| @tsu_node | x | @tsu_node | dev / liderança (PT-BR) | 6 | ativa | tsu.node, Engineering Manager na NP Digital (~4 mil seguidores). Sugerido pelo Mateus. Post enviado era uma pergunta de enquete ("como estão fazendo code review?"), o valor está nas respostas; vigiar o sinal. |
| AI Engineer | youtube | https://www.youtube.com/@aiDotEngineer (channel_id `UCLKPca3kwwd-B59HNr-_lvA`) | IA / engenharia de agentes | 6 | ativa | Sugerido pelo Mateus. RSS: https://www.youtube.com/feeds/videos.xml?channel_id=UCLKPca3kwwd-B59HNr-_lvA (testado, 200, 15 itens, ~2 a 3 vídeos por dia durante eventos). O RSS só guarda os 15 últimos, então em semanas cheias usar `yt-dlp --flat-playlist` na aba de vídeos. Palestras de conferência, muitas de vendors: cruzar. Transcrição oficial em ai.engineer/talks/<video_id>. |
| Latent Space | youtube | https://www.youtube.com/@LatentSpacePod (RSS `UCxBcwypKK-W3GHd_RZ9FZrQ`) | IA / engenharia de IA | 6 | ativa | Aprovado pelo Mateus em 09/12. Por quê: Podcast de engenharia de IA com gente que constrói (ex.: bastidores do ranking da Artificial Analysis v5, agentes e commerce). Complementa o @swyx já ativo e o AI Engineer. Frequência real (RSS): 15 vídeos entre 18/11 e 08/12, ~5,5 por semana. Risco: muita conversa longa com founders divulgando produto; precisa do pré-filtro por título e duração. |
| The Pragmatic Engineer | youtube | https://www.youtube.com/@PragmaticEngineer (RSS `UCPbwhExawYrn9xxI21TFfyw`) | dev / engenharia de software | 6 | ativa | Aprovado pelo Mateus em 09/12. Por quê: Engenharia de software na prática, bastidores de big techs e de infraestrutura (ex.: bare metal da Railway, "adotar IA não é como adotar React"). Combina com o @GergelyOrosz e a newsletter. Frequência real (RSS): 15 vídeos entre 17/11 e 09/12, ~4,8 por semana. Risco: parte do conteúdo é entrevista de empresa (visão da própria empresa) e vários itens parecem cortes do podcast (pelos títulos e pelas poucas visualizações); sobrepõe a newsletter que já seguimos. |
| Modern Software Engineering (Dave Farley) | youtube | https://www.youtube.com/@ModernSoftwareEngineeringYT (RSS `UCCfqyGl3nq_V0bo64CjZh8g`) | dev / boas práticas de engenharia | 6 | ativa | Aprovado pelo Mateus em 09/12. Por quê: Engenharia de software com foco em boas práticas, e agora IA (títulos recentes: estimativas, "as safe as your software", fábrica de software com IA, parceiro de código em tempo real). Ótimo para a subnota de boas práticas. Frequência real (RSS): 15 vídeos entre 01/10 e 09/12, ~1,5 por semana. Risco: menos notícia e mais opinião; bastante conteúdo atemporal, então rende menos pauta nova. |
| Nielsen Norman Group | youtube | https://www.youtube.com/@NNgroup (RSS `UC2oCugzU6W8-h95W7eBTUEg`) | UI/UX | 6 | ativa | Aprovado pelo Mateus em 09/12. Por quê: UX com base em pesquisa, agora com IA (ex.: "Specs Are The New Source Code", "How to catch deception in AI"). Cobre o lado UI/UX. Frequência real (RSS): 15 vídeos entre 22/10 e 08/12, ~2,2 por semana. Risco: o RSS do site já está ativo aqui, então pode repetir conteúdo; não verifiquei a duração dos vídeos, e vários títulos se repetem (ex.: "Specs Are The New Source Code" aparece duas vezes). |
Tipos: `rss`, `blog` (sem RSS), `x`, `youtube`. Status: `ativa`, `dormente` (e `candidata`, conforme as regras acima). Reputação inicial 5, e 6 para as contas seguidas pelo Mateus.

## YouTube: processo

1. **Descoberta barata:** RSS do canal (`https://www.youtube.com/feeds/videos.xml?channel_id=...`). Traz título, descrição (com capítulos) e visualizações, só os 15 últimos vídeos.
2. **Pré-filtro por título, descrição e duração** antes de gastar transcrição: descartar vídeo de iniciante, anúncio de vendor sem conteúdo técnico e workshop de 1 hora (a menos que a descrição mostre algo muito relevante).
3. **Teto de 3 a 5 transcrições por semana.** `bash scripts/transcricao.sh <video_id>` salva `[mm:ss] texto` em `~/.cache/radar-semanal/transcricoes/` (fora do repo).
4. **Trecho confuso:** `bash scripts/frame.sh <video_id> <segundos>` tira 1 frame para ler slide ou código sem assistir.
5. **Citação com minutagem:** pontos vindos de vídeo levam link `https://youtu.be/<id>?t=SEGUNDOS` (ou `&t=` se a URL já tem `?v=`) no `.md` e nos slides.
6. Se o YouTube bloquear (429, bot check), **não contornar com cookies**: reportar e deixar o Mateus decidir.

## Sugeridas (aguardando ok)

Nenhum canal aguardando ok no momento (os dois blogs abaixo são sugestões novas de 11/12; **não são lidos** até o ok do Mateus). Os 4 canais sugeridos em 09/12 (Latent Space, The Pragmatic Engineer, Modern Software Engineering/Dave Farley e Nielsen Norman Group) foram **aprovados pelo Mateus** e estão na lista de ativas.

Avaliado e **não sugerido por ora**: Matt Pocock (https://www.youtube.com/@mattpocockuk), bom conteúdo de TypeScript e skills, mas o RSS mostra o último vídeo em 18/11/2026 (nada há ~3 semanas).

### Sugestões novas (11/12)

- **Quer seguir o blog da Trail of Bits?** https://blog.trailofbits.com/ (RSS `https://blog.trailofbits.com/feed/`, testado, 200). Por quê: trouxe o achado do orjson (pauta 9, nota 9,0) e é fonte primária de segurança de software, com viés conhecido (vende serviços e agora mantém o fork). Frequência: não medi. Risco: parte dos posts é de nicho (auditoria, cripto); precisa de filtro.
- **Quer seguir o blog da Aikido Security?** https://www.aikido.dev/blog (RSS `https://www.aikido.dev/blog/rss.xml`, testado, 200). Por quê: descobriu o ataque à CI da HashiCorp (pauta 3), citada por BleepingComputer e TechTarget. Frequência: não medi. Risco: vendor de segurança, com conteúdo promocional.
| Uber Engineering | x | @UberEng | engenharia / IA | 6 | ativa | Entrou em 16/12 por link do Mateus. Subiu de 5 para 6 em 16/12 (18h): o post do UberBench virou a melhor pauta da semana de 23/12 até agora (8,0, Reserva). |
