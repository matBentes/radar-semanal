---
marp: true
theme: radar
paginate: true
title: "Databricks: 700+ software factories de agentes no Omnigent"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 1. Software factories da Databricks
## 700+ linhas de trabalho com agentes de código, com humano aprovando

Nota **8,5** · média (~5 min) · Semana de 30/12/2026

---

## O que é

- **Fábrica = linha de trabalho inteira:** acha a tarefa, executa, verifica e entrega pra um humano aprovar
- Agente líder quebra o trabalho e distribui para workers com papéis (PM, engenheiro, revisor), cada um com seu harness (Claude Code, Codex) e sandbox
- **Quadro de tickets é a fonte da verdade:** sessão reiniciada recupera contexto pelo ticket
- **Números da Databricks:** 46 mil PRs mergeados no último mês; fábrica de confiabilidade com 650+ PRs em 10 dias e **92%** mergeados sem iteração extra; sandboxes de nuvem de ~0% para **70%+** das sessões em 5 meses

_Fontes: [Databricks Blog](https://www.databricks.com/blog/how-databricks-runs-700-software-factories-omnigent) · [InfoQ](https://www.infoq.com/news/2026/12/databricks-software-factory/)_

---

## Por que importa pra empresa (e dá pra mostrar)

- **Mandato por fábrica:** define o que o agente faz sozinho ("bug fix pequeno pode mergear") e o que precisa de aprovação humana
- **Segurança:** sandbox, acesso MCP limitado e identidade de time, não a conta de uma pessoa
- **Custo:** gasto mediano com IA cresceu **10x** desde julho; roteamento (modelo forte lidera, subagente barato executa) economizou **~30%** em A/B com ~800 engenheiros
- **Código pronto pra agente:** lint e testes e2e fortes viram pré-requisito
- **Dá pra testar:** escolher uma fábrica pequena (testes flaky, dependências) e escrever o mandato com o time

_Fontes: [Databricks Blog](https://www.databricks.com/blog/how-databricks-runs-700-software-factories-omnigent) · [InfoQ](https://www.infoq.com/news/2026/12/databricks-software-factory/)_

---

## Contraponto e fontes

- **Números autodeclarados** por quem vende a plataforma, sem auditoria externa
- Agentes criam atalhos que viram padrão no código; custo cresce rápido
- **"Shadow company" da Anthropic:** agentes inventando burocracia, bloqueando humanos e escrevendo logs difíceis de auditar
- **Ironies of Automation (1983):** quanto melhor a automação, mais difícil o humano supervisionar quando ela falha

**Fontes**
- [Databricks Blog: How Databricks runs 700+ software factories on Omnigent](https://www.databricks.com/blog/how-databricks-runs-700-software-factories-omnigent)
- [InfoQ: QCon AI NY 2026, From One Agent to a Software Factory](https://www.infoq.com/news/2026/12/databricks-software-factory/)
- [The Decoder: Anthropic's "shadow company" of AI agents](https://the-decoder.com/anthropics-shadow-company-of-ai-agents-shows-just-how-weird-the-future-of-work-could-get/)
- [Bainbridge, Ironies of Automation (PDF)](https://ckrybus.com/static/papers/Bainbridge_1983_Automatica.pdf)
