---
marp: true
theme: radar
paginate: true
title: "Vazamento de títulos de chats do Gemini via Punctual"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 8. Vazamento de títulos de chats do Gemini via Punctual
## Filtro no cliente não é controle de acesso

Nota **8,5** · média (~5 min) · Semana de 23/12/2026

---

## O que aconteceu

- O pesquisador Paul Koeck descobriu uma falha no **Punctual**, serviço de streaming em tempo real (WebChannel) usado pelo `gemini.google.com` para avisar o navegador sobre tarefas em andamento
- As notificações por usuário estavam marcadas com `owner = is_public` e dependiam do cliente enviar seu próprio `user_id` como filtro de prefixo no `objectPath`
- Bastava omitir o filtro em **4 requisições HTTP, sem login, cookies ou OAuth**, para receber um feed global ao vivo com títulos de conversas, IDs de chat e um identificador pseudônimo estável (`parts[0]`) de outros usuários
- Reportada em **07/09/2026**, corrigida pelo Google em **19/11/2026** (70 dias depois) e premiada com **US$ 31.337** no programa Google VRP

_Fonte: [Paul Koeck: How I Got a Live Feed of Everyone's Gemini Chat Titles](https://paul.koeck.dev/writeups/gemini-chat-titles)_

---

## Por que importa pra empresa (e dá pra mostrar)

- **Regra de ouro em realtime/pub-sub:** filtrar por `user_id` no tópico ou payload do cliente (WebSocket, SSE, WebChannel, Firebase, Pusher) **não substitui autorização no servidor**
- **Minimização de dados em eventos:** o título gerado pelo LLM ia dentro do caminho do evento (`objectPath.parts[2]`); metadados de notificação devem carregar só IDs e status, nunca texto sensível
- **Teste de regressão de 3 clientes:** verificar só que o cliente deslogado ficou mudo é inconclusivo (o serviço pode estar fora do ar); o teste real exige o dono recebendo o evento enquanto outra conta e um cliente anônimo ficam mudos
- **Dá pra mostrar ao vivo:** o writeup traz um replay interativo do stream JSON e o simulador do teste de 3 clientes direto na página

_Fonte: [Paul Koeck](https://paul.koeck.dev/writeups/gemini-chat-titles) · [Discussão no HN](https://news.ycombinator.com/item?id=50980867)_

---

## Contraponto e fontes

- **Já foi corrigido:** o Google fechou a brecha em 19/11/2026 (confirmado no reteste em 28/11), então não é uma emergência de atualização imediata como a CVE do Node.js 26
- **Escopo limitado:** o feed não expunha prompts completos nem respostas do Gemini, só os títulos gerados automaticamente, IDs, timestamps e o identificador pseudônimo que permitia correlacionar chats da mesma pessoa
- Ainda assim, reforça higiene de dados: nunca colar segredos ou informações confidenciais em chats de IA sem controle corporativo

**Fontes**
- [Paul Koeck: How I Got a Live Feed of Everyone's Gemini Chat Titles](https://paul.koeck.dev/writeups/gemini-chat-titles)
- [Hacker News (153+ pts, discussão de engenharia)](https://news.ycombinator.com/item?id=50980867)
