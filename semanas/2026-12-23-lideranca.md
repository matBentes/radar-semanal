# Pautas para a liderança, semana de 23/12

Apresentação na quarta 23/12 à tarde. Ranking atualizado em 18/12 (9h Manaus).

## Pautas principais (nota acima de 8)

1. **Dirty Wrap: qualquer usuário local vira root no Linux** (~5 min) · Falha no kernel com exploit público, que também escapa de container em alguns hosts; dá pra checar e atualizar os nossos servidores esta semana. [Ver deck (4 slides)](https://matbentes.github.io/radar-semanal/2026-12-23/01-dirty-wrap.html)
2. **Benchmarks de IA enganam na escolha de modelos** (~5 min) · Auditoria mostra bugs graves nos graders, trapaça de agentes e variação de até 34 pontos só trocando o harness; ajuda o time a não comprar ou trocar modelo só por leaderboard. [Ver deck (4 slides)](https://matbentes.github.io/radar-semanal/2026-12-23/02-mentiras-benchmarks-ia.html)

## Extras da Reserva (se sobrar tempo ou quiserem puxar)

- **Extra · UberBench: escolher modelo de agente pelas nossas próprias PRs** (~5 min, nota 8,0) · A Uber construiu um benchmark com PRs reais da empresa e mostra um caminho prático para comparar modelos sem depender de leaderboard genérico.
- **Extra · Incidente na Redis: tokens do GitHub comprometidos** (~5 min, nota 8,0) · Ataque à cadeia de CI e assinatura de pacote APT; checklist direto do que revisar nos nossos workflows do GitHub Actions.
- **Extra · Claude Code: boas práticas para sessões longas sem supervisão** (~5 min, nota 8,0) · Guia do time da Anthropic sobre mover o esforço do prompt para hooks, scripts determinísticos e contexto enxuto.

Deck completo da semana: https://matbentes.github.io/radar-semanal/2026-12-23.html
Detalhes de todas as pautas: https://github.com/matBentes/radar-semanal/blob/main/semanas/2026-12-23.md

---

## Versão enxuta (pra copiar)

```
Oi! Seguem as pautas do Radar Tech para a apresentação de quarta (23/12):

1. Dirty Wrap: qualquer usuário local vira root no Linux, ~5 min
Falha no kernel com exploit público, que também escapa de container em alguns hosts; dá pra checar e atualizar os nossos servidores esta semana.
https://matbentes.github.io/radar-semanal/2026-12-23/01-dirty-wrap.html

2. Benchmarks de IA enganam na escolha de modelos, ~5 min
Auditoria mostra bugs graves nos graders, trapaça de agentes e variação de até 34 pontos só trocando o harness; ajuda o time a não escolher modelo só por leaderboard.
https://matbentes.github.io/radar-semanal/2026-12-23/02-mentiras-benchmarks-ia.html

Deck completo: https://matbentes.github.io/radar-semanal/2026-12-23.html
```
