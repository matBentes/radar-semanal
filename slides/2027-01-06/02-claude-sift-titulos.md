---
marp: true
theme: radar
paginate: true
title: "Claude e títulos de chat enviados à Sift"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 2. Claude e os títulos enviados à Sift
## Títulos de chat foram pra fornecedora de antifraude

Nota **8,5** · média (~5 min) · Semana de 06/01/2027

---

## O que é

- Evidência de cache do Claude Desktop: beacon da **Sift** por `s-cdn.anthropic.com`, com títulos em texto claro, UUID da conta e fingerprint
- A Anthropic confirmou envio não intencional de títulos de chat, projeto e artefato, e localização mobile em casos limitados
- Web e Desktop, todos os planos, de **junho de 2024 a dezembro de 2026**
- Conversas completas não foram compartilhadas; um título pode citar o prompt

_Fontes: [Claude Help Center](https://support.claude.com/en/articles/19350237-chat-titles-and-location-data-erroneously-shared-with-fraud-prevention-provider) · [evidência](https://github.com/DavidBellamy/claude-sift-beacon-evidence)_

---

## Por que importa pra empresa (e dá pra mostrar)

- Título de conversa de trabalho pode revelar cliente, incidente ou sistema
- Segue o Umber Finch da semana de 30/12, agora com admissão oficial de envio a terceiro
- **Ação:** app mobile 1.260709 ou posterior, reiniciar o Desktop, inventariar ferramentas de IA e subprocessadores
- Fora do escopo oficial: API, Bedrock, Vertex, Foundry, CLI do Claude Code, Desktop em modo 3P e Claude for Government

_Fonte: [Claude Help Center](https://support.claude.com/en/articles/19350237-chat-titles-and-location-data-erroneously-shared-with-fraud-prevention-provider)_

---

## Contraponto e fontes

- A Anthropic diz que a Sift afirmou não usar os títulos pra treinar e que está apagando os dados
- A Business Insider cita e-mail dizendo que, em alguns casos, texto de prompt também pode ter ido; a página de ajuda fala em endereço de página com prompt pré-preenchido
- O repositório de evidência é pequeno; a confirmação oficial é o que sustenta a pauta

**Fontes**
- [Claude Help Center](https://support.claude.com/en/articles/19350237-chat-titles-and-location-data-erroneously-shared-with-fraud-prevention-provider)
- [Evidência do beacon da Sift](https://github.com/DavidBellamy/claude-sift-beacon-evidence)
- [Business Insider](https://www.businessinsider.com/anthropic-collected-sent-user-data-to-vendor-for-2-years-2026-12)
- [Hacker News](https://news.ycombinator.com/item?id=51134890)
