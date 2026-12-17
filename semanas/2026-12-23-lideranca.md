Oi! Seguem as pautas do Radar Tech para a apresentação de quarta (23/12). Me diz quais aprovam, que eu monto o slide só com elas.

**Pautas principais (nota acima de 8)**

- **Dirty Wrap: qualquer usuário local vira root no Linux** (nota 8,5, ~5 min): falha no kernel com exploit público, que também escapa de container em alguns hosts; dá pra checar e atualizar os nossos servidores esta semana. É escalada local, não remota. [Deck da pauta](https://matbentes.github.io/radar-semanal/2026-12-23/01-dirty-wrap.html)

**Extras (Reserva, nota 8 ou menos, sem deck próprio)**

- **Uber SWE Benchmark (UberBench)** (nota 8,0, ~5 min): mostra como escolher modelo de agente de código com as nossas próprias PRs, medindo nota e custo por tarefa juntos. Benchmark interno, sem replicação de fora. [Blog da Uber](https://www.uber.com/us/en/blog/uber-swe-benchmark/)
- **Incidente na Redis** (nota 8,0, ~5 min): tokens do GitHub comprometidos levaram a workflows maliciosos; quem instala Redis de packages.redis.io precisa trocar a chave de assinatura. [Post da Redis](https://redis.io/blog/security-incident-redis-development-systems-122026/)
- **Cloudflare: bindings OIDC para Workers** (nota 8,0, ~5 min): o código nunca vê o token nem a credencial, boa prática de segredos inclusive para agentes. Beta e só em Workers. [Blog da Cloudflare](https://blog.cloudflare.com/oidc-workers-bindings/)

Deck completo da semana: https://matbentes.github.io/radar-semanal/2026-12-23.html
Detalhes de todas as pautas: https://github.com/matBentes/radar-semanal/blob/main/semanas/2026-12-23.md

---

## Versão enxuta (pra copiar)

`§`
Oi! Seguem as pautas do Radar Tech para a apresentação de quarta (23/12):

1. Dirty Wrap: qualquer usuário local vira root no Linux, ~5 min
Falha no kernel com exploit público, que também escapa de container em alguns hosts; dá pra checar e atualizar os nossos servidores esta semana.
https://matbentes.github.io/radar-semanal/2026-12-23/01-dirty-wrap.html

Deck completo: https://matbentes.github.io/radar-semanal/2026-12-23.html
`§`
