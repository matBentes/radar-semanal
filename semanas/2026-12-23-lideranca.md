# Pautas para a liderança, semana de 23/12

Apresentação na quarta 23/12 à tarde. Ranking atualizado em 19/12 (18h Manaus).

## Pautas principais (nota acima de 8)

1. **Dirty Wrap: qualquer usuário local vira root no Linux** (~5 min) · Falha no kernel com exploit público, que também escapa de container em alguns hosts; dá pra checar e atualizar os nossos servidores esta semana. [Ver deck (4 slides)](https://matbentes.github.io/radar-semanal/2026-12-23/01-dirty-wrap.html)
2. **Benchmarks de IA enganam na escolha de modelos** (~5 min) · Auditoria mostra bugs graves nos graders, trapaça de agentes e variação de até 34 pontos só trocando o harness; ajuda o time a não comprar ou trocar modelo só por leaderboard. [Ver deck (4 slides)](https://matbentes.github.io/radar-semanal/2026-12-23/02-mentiras-benchmarks-ia.html)
3. **Gemini Helium: modelo rápido para coding e subagentes paralelos** (~5 min) · Novo modelo da Google DeepMind a US$ 1,50/US$ 7,50 por 1M tokens com 40% menos tokens de saída; boa opção de worker barato para automações e tarefas de código em paralelo. [Ver deck (4 slides)](https://matbentes.github.io/radar-semanal/2026-12-23/03-gemini-helium.html)
4. **Muse Glimmer 1.5: modelo aberto de 30B para código local com 1M de contexto** (~5 min) · Modelo multimodal da Meta que roda offline em 32 GB de RAM via llama.cpp e vLLM; abre caminho prático para agentes em código sensível sem mandar dados para API externa. [Ver deck (4 slides)](https://matbentes.github.io/radar-semanal/2026-12-23/04-muse-glimmer-1-5.html)
5. **Postmortem da 1Password: entrevista falsa, SSH e deploy sem revisão no CI/CD** (~5 min) · Análise oficial mostra como um teste técnico falso virou deploy em produção por 24 minutos; checklist direto de proteção de tags, segredos de CI e acesso remoto para auditar nossos repositórios. [Ver deck (4 slides)](https://matbentes.github.io/radar-semanal/2026-12-23/05-1password-postmortem-cicd.html)

## Extras da Reserva (se sobrar tempo ou quiserem puxar)

- **Extra · Identidade e autorização para agentes em produção (QCon AI NY)** (~5 min, nota 8,0) · Padrões concretos da OpenAI e Block para manter credenciais fora do contexto do modelo e conceder permissões temporárias só após validação.
- **Extra · UberBench: escolher modelo de agente pelas nossas próprias PRs** (~5 min, nota 8,0) · A Uber construiu um benchmark com PRs reais da empresa e mostra um caminho prático para comparar modelos sem depender de leaderboard genérico.
- **Extra · Incidente na Redis: contas do GitHub comprometidas** (~5 min, nota 8,0) · Ataque confirmado via contas de engenheiros atingiu 9 repos públicos e a chave de assinatura do APT; checklist direto do que revisar nos nossos workflows do GitHub Actions.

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

3. Gemini Helium: modelo rápido para coding e subagentes paralelos, ~5 min
Novo modelo da Google DeepMind a US$ 1,50/US$ 7,50 por 1M tokens com 40% menos tokens de saída; boa opção de worker barato para automações e código em paralelo.
https://matbentes.github.io/radar-semanal/2026-12-23/03-gemini-helium.html

4. Muse Glimmer 1.5: modelo aberto de 30B para código local com 1M de contexto, ~5 min
Modelo multimodal da Meta que roda offline em 32 GB de RAM via llama.cpp e vLLM; abre caminho prático para agentes em código sensível sem mandar dados para API externa.
https://matbentes.github.io/radar-semanal/2026-12-23/04-muse-glimmer-1-5.html

5. Postmortem da 1Password: entrevista falsa, SSH e deploy sem revisão no CI/CD, ~5 min
Análise oficial mostra como um teste técnico falso virou deploy em produção por 24 minutos; checklist direto de proteção de tags, segredos de CI e acesso remoto para auditar nossos repositórios.
https://matbentes.github.io/radar-semanal/2026-12-23/05-1password-postmortem-cicd.html

Deck completo: https://matbentes.github.io/radar-semanal/2026-12-23.html
```
