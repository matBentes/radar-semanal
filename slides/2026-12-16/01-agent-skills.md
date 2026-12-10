---
marp: true
theme: radar
paginate: true
title: "Agent skills em produção: Uber, Cloudflare e JetBrains"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Agent skills em produção
## Uber, Cloudflare e JetBrains mostram como testar e distribuir

Nota **9,0** · média (~5 min) · Radar Tech, semana de 16/12

---

## O que é

- Skill = instruções + scripts + referências que o agente carrega para uma tarefa
- **Uber:** A/B com juiz cego, mesmos prompts com e sem a skill. A de data warehouse venceu **87%** das comparações
- **Cloudflare:** nova security-audit-skill open source, **US$ 15 a 100** por auditoria de um serviço típico
- **JetBrains:** skill `goland-debugger`, o agente usa o debugger de verdade em vez de `print`

_Fontes: [InfoQ](https://www.infoq.com/news/2026/12/uber-agent-skills/) · [Cloudflare](https://blog.cloudflare.com/new-security-audit-skill/) · [JetBrains](https://blog.jetbrains.com/go/2026/12/09/goland-debugger-skill/)_

---

## Por que importa pra empresa

- Skills viraram a forma de empacotar conhecimento para agentes, e quase ninguém mede se elas ajudam
- Uber: sem a skill, +13% de tool calls, **6x** mais erros de tool, +31% de tempo
- Uber distribui em camadas: catálogo com **5.000+ skills**, ~100 sempre ligadas, telemetria via OpenTelemetry

---

## Na prática e fontes

- Escreva ou escolha uma skill do time e rode os mesmos prompts **com e sem** ela
- Compare acerto, número de tool calls, erros e tempo
- Versione as skills e revise as que não melhoram o resultado

**Fontes**
- [InfoQ: How Uber Tests Whether Agent Skills Improve Results](https://www.infoq.com/news/2026/12/uber-agent-skills/)
- [Cloudflare: Open-sourcing the new security-audit skill](https://blog.cloudflare.com/new-security-audit-skill/)
- [JetBrains: GoLand's Debugger Skill](https://blog.jetbrains.com/go/2026/12/09/goland-debugger-skill/)
