Oi! Seguem as pautas do Radar Tech para a apresentação de quarta (16/12). Me diz quais aprovam, que eu monto o slide só com elas.

**Pautas principais (nota acima de 8)**

1. **Agent skills em produção (Uber, Cloudflare e JetBrains)** (nota 8,5, ~5 min)
   Por que importa: mostra como testar se uma skill de agente realmente melhora o resultado antes de distribuir pro time.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/01-agent-skills.html

2. **Estado da IA em produção em 2026 (Vercel)** (nota 8,5, ~10 min)
   Por que importa: dá números reais de uso e custo por provedor para decidir modelo, fallback e orçamento.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/02-vercel-estado-ia.html

3. **Incidente na CI da HashiCorp e no HCP Terraform** (nota 9,0, ~5 min)
   Por que importa: risco de supply chain na infra, com ações práticas imediatas (fixar versões, evitar upgrades automáticos). Atualização 16/12: a HashiCorp confirmou que um pequeno grupo de clientes foi afetado. O HCP Terraform ficou cerca de 133 h fora do ar e foi restaurado em 15/12, com o auto-apply desligado em todos os workspaces (cada time religa quando quiser) e o audit log estendido até 28/12 nos planos Standard e Premium.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/03-hashicorp-incidente.html

4. **Menos harness, mais modelo (Anthropic, Microsoft e Google DeepMind)** (nota 8,5, ~10 min)
   Por que importa: prompt e regra em excesso nos nossos agentes pode aumentar custo sem ganho; dá pra auditar e medir hoje. Obs.: os números ainda não têm replicação independente.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/04-menos-harness.html

8. **Migração com agentes: uma regra no CI (ast-grep) e uma skill descartável** (nota 8,5, ~5 min)
   Por que importa: toda empresa tem migração parada pela metade; uma regra de análise estática no CI mantém o agente honesto e a lista de exceções vira o backlog. Obs.: benchmark do próprio autor (palestra no AI Engineer).
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/08-migracao-ast-grep.html

9. **orjson: falhas críticas em biblioteca JSON do Python, sem correção do mantenedor** (nota 9,0, ~5 min)
   Por que importa: muita stack Python (inclusive libs de IA) herda o orjson sem saber; dá pra checar em minutos quem usa e decidir a troca. Obs.: a recomendação vem da Trail of Bits, que criou o fork, mas a OpenAI achou as falhas de forma independente.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/09-orjson-vulnerabilidades.html

10. **Cripto: navegadores e Windows deixam de confiar em certificados com CA P-256** (nota 8,5, ~5 min)
   Por que importa: em fev/mar de 2027 site com cadeia P-256 passa a ser bloqueado no navegador; dá pra fazer o inventário dos nossos certificados agora e checar ao vivo. Obs.: o ataque que motivou a mudança não tem detalhe público.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/10-cripto-p256.html

**Extras (Reserva, nota 8 ou menos, sem deck próprio)**

- **Modelo aberto já iguala o frontier de junho em ataque cibernético (UK AISI)** (nota 8,0, ~5 min): capacidade ofensiva de ponta chegando a modelos abertos; reforça o básico de segurança (patch, superfície mínima).
- **PayPal MCP Gateway** (nota 8,0, ~5 min): exemplo de como escalar MCP com identidade e autorização centralizadas, sem lotar o contexto do modelo.
- **GPT-6.3 Astra (OpenAI)** (nota 8,0, ~5 min): novo modelo principal, ~4x mais barato por tarefa que o líder segundo medição independente; pesa na escolha de modelo padrão, mas a taxa de alucinação subiu.

Deck completo da semana: https://matbentes.github.io/radar-semanal/2026-12-16.html
Detalhes de todas as pautas: https://github.com/matBentes/radar-semanal/blob/main/semanas/2026-12-16.md

---

## Versão enxuta (pra copiar)

```
Oi! Seguem as pautas do Radar Tech para a apresentação de quarta (16/12). Me diz quais aprovam, que eu monto o slide só com elas.

1. Agent skills em produção (Uber, Cloudflare e JetBrains), ~5 min
Como testar se uma skill de agente realmente melhora o resultado antes de distribuir pro time.
https://matbentes.github.io/radar-semanal/2026-12-16/01-agent-skills.html

2. Estado da IA em produção em 2026 (Vercel), ~10 min
Números reais de uso e custo por provedor para decidir modelo, fallback e orçamento.
https://matbentes.github.io/radar-semanal/2026-12-16/02-vercel-estado-ia.html

3. Incidente na CI da HashiCorp e no HCP Terraform, ~5 min
Risco de supply chain na infra, com ações imediatas (fixar versões, evitar upgrade automático). Há clientes afetados confirmados. O HCP Terraform voltou em 15/12, depois de cerca de 133 h fora do ar, com o auto-apply desligado (cada time religa).
https://matbentes.github.io/radar-semanal/2026-12-16/03-hashicorp-incidente.html

4. Menos harness, mais modelo (Anthropic, Microsoft e Google DeepMind), ~10 min
Prompt e regra em excesso nos agentes pode aumentar custo sem ganho; dá pra auditar hoje. Os números ainda não têm replicação independente.
https://matbentes.github.io/radar-semanal/2026-12-16/04-menos-harness.html

8. Migração com agentes: regra no CI (ast-grep) e skill descartável, ~5 min
Uma regra de análise estática no CI mantém o agente honesto e a lista de exceções vira o backlog. Benchmark do próprio autor.
https://matbentes.github.io/radar-semanal/2026-12-16/08-migracao-ast-grep.html

9. orjson: falhas críticas em biblioteca JSON do Python, sem correção do mantenedor, ~5 min
Muita stack Python (inclusive libs de IA) herda o orjson sem saber; dá pra checar em minutos quem usa e decidir a troca. A recomendação vem de quem criou o fork, mas a OpenAI achou as falhas de forma independente.
https://matbentes.github.io/radar-semanal/2026-12-16/09-orjson-vulnerabilidades.html

10. Cripto: navegadores e Windows deixam de confiar em certificados com CA P-256, ~5 min
Em fev/mar de 2027 site com cadeia P-256 passa a ser bloqueado; dá pra inventariar nossos certificados agora. O ataque que motivou a mudança não tem detalhe público.
https://matbentes.github.io/radar-semanal/2026-12-16/10-cripto-p256.html

Deck completo: https://matbentes.github.io/radar-semanal/2026-12-16.html
```
