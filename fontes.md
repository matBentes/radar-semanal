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
| OpenAI News | rss | https://openai.com/news/rss.xml | IA | 5 | ativa | Anúncios de produto, pesquisa e Codex. Feed grande, filtrar por data. |
| Anthropic News | blog | https://www.anthropic.com/news | IA | 5 | ativa | Sem RSS (404 em /news/rss.xml e /rss.xml). Checar a página direto. |
| Claude Developers Blog | rss | https://claude.dev/rss.xml | IA / dev | 5 | ativa | Boas práticas de agentes e harness, com números. |
| Google DeepMind Blog | rss | https://deepmind.google/blog/rss.xml | IA | 5 | ativa | Modelos e pesquisa do Google. |
| GitHub Blog | rss | https://github.blog/feed/ | dev | 5 | ativa | Copilot, segurança, plataforma. Links saem em blog.github.com. |
| Vercel Blog e Changelog | rss | https://vercel.com/atom | dev / IA | 5 | ativa | Atom com blog e changelog. Relatórios de uso de IA em produção. |
| Simon Willison | rss | https://simonwillison.net/atom/everything/ | IA / dev | 5 | ativa | Notas rápidas e práticas sobre LLMs e ferramentas. |
| Hacker News (front page) | rss | https://news.ycombinator.com/rss | dev / geral | 5 | ativa | Termômetro do que a comunidade está lendo. Muito ruído, filtrar. |
| The Pragmatic Engineer | rss | https://newsletter.pragmaticengineer.com/feed | dev / carreira | 5 | ativa | Gergely Orosz. Engenharia em empresas grandes e startups. |
| Latent Space | rss | https://www.latent.space/feed | IA | 5 | ativa | AINews diário com resumo do Twitter de IA. Feed pesado. |
| Smashing Magazine | rss | https://www.smashingmagazine.com/feed/ | UI/UX / front-end | 5 | ativa | Artigos longos de design e front-end. Tem posts promocionais. |
| Nielsen Norman Group | rss | https://www.nngroup.com/feed/rss/ | UI/UX | 5 | ativa | Pesquisa de UX. Publica poucos itens por semana. |
| Figma Blog | rss | https://www.figma.com/blog/feed/atom.xml | UI/UX | 5 | ativa | Produto e processo de design. Feed tem histórico enorme. |
| InfoQ | rss | https://feed.infoq.com/ | dev / arquitetura | 5 | ativa | Notícias e apresentações de engenharia. Bom para casos de empresas. |
| Cloudflare Blog | rss | https://blog.cloudflare.com/rss/ | dev / segurança | 5 | ativa | Infra, segurança e IA aplicada. |
| Hugging Face Blog | rss | https://huggingface.co/blog/feed.xml | IA | 5 | ativa | Inclui posts da comunidade, qualidade varia. |
| web.dev | rss | https://web.dev/feed.xml | front-end | 5 | dormente | Feed ok, mas último post em 02/10/2026. Reativar se voltar a publicar. |
| @simonw | x | @simonw | IA / dev | 5 | ativa | Simon Willison, ~268 mil seguidores. Handle conferido via API de leitura. |
| @karpathy | x | @karpathy | IA | 5 | ativa | Andrej Karpathy, ~4,5 mi de seguidores. Posta pouco, mas pesa quando posta. |
| @swyx | x | @swyx | IA / dev | 5 | ativa | Latent Space e AI Engineer. Opinião sobre mercado de IA. |
| @GergelyOrosz | x | @GergelyOrosz | dev / carreira | 5 | ativa | Pragmatic Engineer. Bastidores de big techs e startups. |
| @addyosmani | x | @addyosmani | dev / IA | 6 | ativa | Addy Osmani, hoje no Claude Code. Dicas de agentes e front-end. Seguido pelo Mateus. |
| @rauchg | x | @rauchg | dev / IA | 5 | ativa | CEO da Vercel. Anúncios de produto e tendências de web. |
| @AnthropicAI | x | @AnthropicAI | IA | 5 | ativa | Conta oficial. Lançamentos e pesquisa. |
| @GoogleDeepMind | x | @GoogleDeepMind | IA | 5 | ativa | Conta oficial. Lançamentos de modelos. |
| @ClaudeDevs | x | @ClaudeDevs | dev / IA | 6 | ativa | Conta oficial de devs do Claude (~888 mil seguidores). Seguido pelo Mateus. Fonte primária de posts de boas práticas, mas é vendor: cruzar. |
| @theo | x | @theo | dev / web | 6 | ativa | Theo (t3.gg), CEO da T3 Chat. Seguido pelo Mateus. Muito opinião e piada, o conteúdo útil costuma estar no post citado. |
| @poteto | x | @poteto | dev / IA | 6 | ativa | Perfil pessoal (~417 mil seguidores). Seguido pelo Mateus. Post enviado era meme sem conteúdo técnico, vigiar o sinal. |
| @WillDobrev | x | @WillDobrev | IA / dev (PT-BR) | 6 | ativa | Perfil em português sobre IA, agentes e carreira (~5 mil seguidores). Seguido pelo Mateus. Post enviado era só uma pergunta. |
| @guilippert_v4 | x | @guilippert_v4 | dev / IA (PT-BR) | 6 | ativa | Guilherme Lippert, CPTO da V4 Company (~2 mil seguidores). Seguido pelo Mateus. Relatos de observação própria, nem sempre confirmados. |

Tipos: `rss`, `blog` (sem RSS), `x`. Status: `ativa`, `dormente` (e `candidata`, conforme as regras acima). Reputação inicial 5, e 6 para as contas seguidas pelo Mateus.
