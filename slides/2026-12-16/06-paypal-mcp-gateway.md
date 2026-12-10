---
marp: true
theme: radar
paginate: true
title: "PayPal MCP Gateway: ~200 servidores MCP atrás de uma porta só"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# PayPal MCP Gateway
## ~200 servidores MCP e 3,6 mi de chamadas atrás de uma porta só

Nota **8,5** · média (~5 min) · Radar Tech, semana de 16/12

---

## O que é

- Gateway de MCP: **3.318 tools** e mais de **3,6 milhões** de chamadas
- Clientes (gente, agentes internos, externos aprovados) conectam em **um** ponto
- Permissão checada na **descoberta** e revalidada **antes de executar**
- Em vez de milhares de schemas, duas meta-tools: `tool_search` (busca semântica) e `execute_tool`

_Fonte: [InfoQ](https://www.infoq.com/news/2026/12/paypal-mcp-gateway-tool/)_

---

## Por que importa pra empresa

- Mostra como escalar MCP em empresa grande sem virar bagunça
- Lição do time: repassar requisição foi a parte fácil; **identidade, autorização e onboarding** levaram a maior parte do tempo
- Onboarding com checagem de dependências e inspeção de metadata das tools (descrição enganosa, conteúdo escondido)
- Uber tem arquitetura parecida: 800+ servidores e 5.000+ tools

---

## Fontes

- [InfoQ: PayPal MCP Gateway Handles 3.6M Tool Calls Across Nearly 200 Servers](https://www.infoq.com/news/2026/12/paypal-mcp-gateway-tool/)

_Uma fonte só (InfoQ), que resume o post de engenharia do PayPal._
