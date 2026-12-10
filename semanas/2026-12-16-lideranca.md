Oi! Seguem as pautas do Radar Tech para a apresentação de quarta (16/12). Me diz quais aprovam, que eu monto o slide só com elas.

**Pautas principais (nota acima de 8)**

1. **Agent skills em produção (Uber, Cloudflare e JetBrains)** (nota 8,5, ~5 min)
   Por que importa: mostra como testar se uma skill de agente realmente melhora o resultado antes de distribuir pro time.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/01-agent-skills.html

2. **Estado da IA em produção em 2026 (Vercel)** (nota 8,5, ~10 min)
   Por que importa: dá números reais de uso e custo por provedor para decidir modelo, fallback e orçamento.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/02-vercel-estado-ia.html

3. **Incidente na CI da HashiCorp e no HCP Terraform** (nota 9,0, ~5 min)
   Por que importa: risco de supply chain na infra, com ações práticas imediatas (fixar versões, evitar upgrades automáticos).
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/03-hashicorp-incidente.html

4. **Menos harness, mais modelo (Anthropic, Microsoft e Google DeepMind)** (nota 8,5, ~10 min)
   Por que importa: prompt e regra em excesso nos nossos agentes pode aumentar custo sem ganho; dá pra auditar e medir hoje. Obs.: os números ainda não têm replicação independente.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/04-menos-harness.html

5. **Modelo aberto iguala o frontier de junho em ataque cibernético (UK AISI)** (nota 8,5, ~5 min)
   Por que importa: capacidade ofensiva de ponta está chegando a modelos abertos, o que reforça o básico de segurança (patch, superfície mínima).
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/05-modelo-aberto-cyber.html

6. **PayPal MCP Gateway** (nota 8,5, ~5 min)
   Por que importa: exemplo de como escalar MCP com identidade e autorização centralizadas, sem lotar o contexto do modelo.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/06-paypal-mcp-gateway.html

7. **Nano Banana 3: edição por camadas e SVG editável** (nota 8,5, ~5 min)
   Por que importa: texto trocável por idioma ou campanha em peças visuais sem nova chamada ao modelo, útil para UI/UX e marketing.
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/07-nano-banana-3.html

8. **Migração com agentes: uma regra no CI (ast-grep) e uma skill descartável** (nota 8,5, ~5 min)
   Por que importa: toda empresa tem migração parada pela metade; uma regra de análise estática no CI mantém o agente honesto e a lista de exceções vira o backlog. Obs.: benchmark do próprio autor (palestra no AI Engineer).
   Deck: https://matbentes.github.io/radar-semanal/2026-12-16/08-migracao-ast-grep.html

**Extras (Reserva, nota 8 ou menos, sem deck próprio)**

- **Linear lança Workbench e Review Agent** (nota 8,0, ~5 min): ferramenta de gestão de trabalho entrando na execução e revisão de código com agentes.
- **Railway: nuvem em bare metal com 48 pessoas** (nota 7,5, ~5 min): lições de infraestrutura enxuta e de um incidente de segurança.
- **AWS AgentCore payments fecha venda com Stripe, PayPal e Amazon Pay** (nota 7,5, ~2 min): pagamento dentro do chat com aprovação do comprador.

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
Risco de supply chain na infra, com ações imediatas (fixar versões, evitar upgrade automático).
https://matbentes.github.io/radar-semanal/2026-12-16/03-hashicorp-incidente.html

4. Menos harness, mais modelo (Anthropic, Microsoft e Google DeepMind), ~10 min
Prompt e regra em excesso nos agentes pode aumentar custo sem ganho; dá pra auditar hoje. Os números ainda não têm replicação independente.
https://matbentes.github.io/radar-semanal/2026-12-16/04-menos-harness.html

5. Modelo aberto iguala o frontier de junho em ataque cibernético (UK AISI), ~5 min
Capacidade ofensiva chegando a modelos abertos reforça o básico de segurança.
https://matbentes.github.io/radar-semanal/2026-12-16/05-modelo-aberto-cyber.html

6. PayPal MCP Gateway, ~5 min
Como escalar MCP com identidade e autorização centralizadas sem lotar o contexto do modelo.
https://matbentes.github.io/radar-semanal/2026-12-16/06-paypal-mcp-gateway.html

7. Nano Banana 3: camadas e SVG editável, ~5 min
Texto trocável por idioma ou campanha em peças visuais sem nova chamada ao modelo.
https://matbentes.github.io/radar-semanal/2026-12-16/07-nano-banana-3.html

8. Migração com agentes: regra no CI (ast-grep) e skill descartável, ~5 min
Uma regra de análise estática no CI mantém o agente honesto e a lista de exceções vira o backlog. Benchmark do próprio autor.
https://matbentes.github.io/radar-semanal/2026-12-16/08-migracao-ast-grep.html

Deck completo: https://matbentes.github.io/radar-semanal/2026-12-16.html
```
