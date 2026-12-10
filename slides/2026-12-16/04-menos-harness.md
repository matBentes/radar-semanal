---
marp: true
theme: radar
paginate: true
title: "Menos harness, mais modelo: Anthropic e Microsoft"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Menos harness, mais modelo
## Anthropic e Microsoft chegaram na mesma conclusão

Nota **8,5** · longa (~10 min) · Radar Tech, semana de 16/12

---

## O que é

- Com modelo de fronteira, instrução e estrutura demais **atrapalha**
- **Anthropic** (08/12): lista anti-padrões de harness. Ritual de verificação: **+23%** de custo; revisor em toda tool call: **+89%**
- Claude Code removeu **mais de 80%** do prompt de sistema para Opus 5 e Fable 5, sem perda medida
- **Freehand (Microsoft):** prompt de ~200 palavras, **uma tool (bash)**, **+5,1 pontos** em média com **~45% menos custo**

_Fontes: [Anthropic](https://claude.dev/blog/unhobbling-agent-harnesses/) · [Freehand](https://microsoft.github.io/FreeHand/)_

---

## Por que importa pra empresa

- Todo agente que a gente monta tem prompt e regra acumulada de modelo antigo
- Dá pra auditar hoje: `/doctor prompt-audit` (CLAUDE.md e skills) ou `/claude-api harness-audit` (código do harness)
- Meça com evals **antes e depois**: nota e custo
- Revise regras antigas: diga quando valem e por quê

---

## Contraponto e fontes

- Números da Anthropic: benchmark próprio de brinquedo, ilustrativo
- Freehand: avaliado pelos próprios autores, **sem replicação independente** ainda
- [Issue #203](https://github.com/microsoft/FreeHand/issues/203): diferenças de baseline (Claude Code + Opus 5.5: 54,9% no paper vs 64,2% na referência pública, segundo a issue)
- Modelos mais fracos: harness oficial ganha de **5 a 7 pontos** ([resenha](https://theforloops.com/posts/freehand-agent-harness-review))
- **Google DeepMind** (Philipp Schmid) chega na mesma tese: Bash como tool única custou ~2x menos por tarefa ([08:43](https://youtu.be/AnUH-wLTizU?t=523)), mas rodou **uma vez** por tarefa, então pode ser ruído ([08:13](https://youtu.be/AnUH-wLTizU?t=493))

**Fontes**
- [Anthropic: Unhobbling agent harnesses](https://claude.dev/blog/unhobbling-agent-harnesses/)
- [Freehand: The Bitter Lesson Comes to Agent Harnesses](https://microsoft.github.io/FreeHand/)
- [Post do @ClaudeDevs](https://x.com/ClaudeDevs/status/2130377920824877172) · [Post do @addyosmani](https://x.com/addyosmani/status/2130565205382009002)
- [AI Engineer: I deleted 90% of my harness, Philipp Schmid](https://youtu.be/AnUH-wLTizU)
