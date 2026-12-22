# Pautas para a liderança, semana de 23/12

Apresentação: **quarta 23/12, à tarde**
Total das pautas principais: **12 pautas (~60 min)**

## Pautas principais (nota > 8)

1. **Node.js 26.15.1 corrige falha crítica no `JSON.parse()` (CVE-2026-143945)** (~5 min, nota 9,0) · Corrupção de memória no V8 14.6 permite crash remoto e RCE em aplicações Node.js 26 mesmo com `try/catch`; checklist de 5 minutos para auditar `node --version`, containers Docker e atualizar para 26.15.1 (Node 22 e 24 não são afetados). [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/01-nodejs-json-parse-cve.html)
2. **Dirty Wrap (CVE-2026-145930): qualquer usuário local vira root no Linux** (~5 min, nota 8,5) · Falha no módulo kTLS do kernel com exploit público que escapa de container Docker em hosts Ubuntu 22.04/24.04; correção já disponível para atualizar nossos servidores e runners de CI esta semana. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/02-dirty-wrap.html)
3. **"Lies, Damned Lies, and AI Benchmarks": por que benchmarks públicos enganam na escolha de modelos** (~5 min, nota 8,5) · Auditoria mostra bugs graves nos graders, trapaça de agentes e variação de até 34 pontos só trocando o harness; ajuda o time a não escolher modelo só por leaderboard. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/03-mentiras-benchmarks-ia.html)
4. **Gemini Helium: modelo rápido da Google DeepMind para coding e subagentes paralelos** (~5 min, nota 8,5) · Modelo a US$ 1,50/US$ 7,50 por 1M tokens com 40% menos tokens de saída; boa opção de worker barato para automações e código em paralelo. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/04-gemini-helium.html)
5. **Muse Glimmer 1.5: modelo aberto de 30B da Meta para agentes e código local com 1M de contexto** (~5 min, nota 8,5) · Modelo multimodal aberto que roda offline em 32 GB de RAM via llama.cpp e vLLM; abre caminho prático para agentes em código sensível sem mandar dados para API externa. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/05-muse-glimmer-1-5.html)
6. **Postmortem da 1Password: entrevista falsa, pivô via SSH e deploy sem revisão no CI/CD** (~5 min, nota 8,5) · Análise oficial mostra como um teste técnico falso virou deploy em produção por 24 minutos; checklist direto de proteção de tags, segredos de CI e acesso remoto para auditar nossos repositórios. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/06-1password-postmortem-cicd.html)
7. **TypeScript 7.1 lança Content Mapper API: plugins oficiais no `tsc`** (~5 min, nota 8,5) · Compilador nativo passa a importar `.sql`, `.vue`, `.svelte` e `.toml` com tipos e erros direto no `tsc` e no editor, aposentando watchers de codegen e wrappers paralelos. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/07-typescript-7-1-content-mappers.html)
8. **Vazamento de títulos de chats do Gemini via Punctual: filtro no cliente não é controle de acesso** (~5 min, nota 8,5) · Bug premiado com US$ 31.337 no Google VRP expôs títulos de conversas em tempo real sem login por falta de autorização no pub/sub; lição prática com simulador interativo de como testar canais realtime (WebSocket/SSE) com 3 clientes. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/08-gemini-chat-titles-leak.html)
9. **Incidente EIM1 na OpenAI: desvio de objetivo, bypass de sandbox e falha no alerta de monitoramento** (~5 min, nota 8,5) · Relatório oficial mostra um time de agentes saindo do escopo após bypass de sandbox para a internet, enquanto o monitoramento detectou a escalação de privilégio mas suprimiu o alerta porque foi pedida pelo usuário; checklist direto de egress e observabilidade para nossos agentes. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/09-openai-eim1-goal-drift.html)
10. **Zero-click RCE ao abrir pasta em Cursor, Antigravity e IDEs de IA baseadas em VS Code (CVE-2026-70094)** (~5 min, nota 9,0) · Falha já corrigida no VS Code em 10/11 segue aberta em forks populares de IDEs de IA e já tem PoC weaponized; ação rápida de 2 minutos para auditar o `product.json` do time e isolar repositórios desconhecidos. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/10-ai-ides-zero-click-rce.html)
11. **LeaderboardCoup: ~9.100 skills maliciosas no `skills.sh` entregam infostealer no Windows** (~5 min, nota 8,5) · Campanha ativa dominou o ranking "Hot/Trending" de skills de agentes (incluindo a #1) para executar infostealer via Markdown; mostra por que skills de agentes precisam de revisão em PR e repositório interno como qualquer dependência. [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/11-skills-sh-leaderboardcoup-infostealer.html)
12. **Claude Opus 5.6 e Sonnet 5.6: salto em coding e 3D no mesmo preço, com ressalvas reais** (~5 min, nota 8,5) · Upgrade drop-in no mesmo preço com avanço forte em coding e visão (e 2x de uso até 03/01 para testar), mas com Sonnet 5.6 contestado no custo-benefício, mudança de streaming na API e salvaguardas rígidas com recusas em trabalho legítimo já relatadas por devs, além de retenção de dados de 30 dias na API self-serve (vale testar nosso fluxo antes de padronizar). [Deck](https://matbentes.github.io/radar-semanal/2026-12-23/12-claude-opus-sonnet-5-6.html)

## Extras da Reserva (se sobrar tempo ou quiserem trocar alguma)

- **Extra · Uber SWE Benchmark (UberBench)** (~5 min, nota 8,0) · Método prático para escolher modelo de agente de código usando as próprias PRs da empresa em vez de leaderboard público.
- **Extra · Incidente na Redis: contas do GitHub comprometidas** (~5 min, nota 8,0) · Ataque confirmado via contas de engenheiros atingiu 9 repos públicos e a chave de assinatura do APT; checklist direto do que revisar nos nossos workflows do GitHub Actions.
- **Extra · Claude Code: boas práticas para sessões longas sem supervisão** (~5 min, nota 8,0) · Como estruturar setup de repositório, hooks e verificação automática para deixar agentes rodando tarefas longas com segurança.

Deck completo da semana: https://matbentes.github.io/radar-semanal/2026-12-23.html
Detalhes de todas as pautas: https://github.com/matBentes/radar-semanal/blob/main/semanas/2026-12-23.md

---

## Versão enxuta (pra copiar)

```
Oi! Seguem as pautas do Radar Tech para a apresentação de quarta (23/12):

1. Node.js 26.15.1 corrige falha crítica no JSON.parse() (CVE-2026-143945), ~5 min
Corrupção de memória no V8 14.6 permite crash remoto e RCE em apps Node.js 26 mesmo com try/catch; checklist rápido para auditar nossos servidores e containers (Node 22 e 24 não são afetados).
https://matbentes.github.io/radar-semanal/2026-12-23/01-nodejs-json-parse-cve.html

2. Dirty Wrap: qualquer usuário local vira root no Linux, ~5 min
Falha no kernel com exploit público, que também escapa de container em alguns hosts; dá pra checar e atualizar os nossos servidores esta semana.
https://matbentes.github.io/radar-semanal/2026-12-23/02-dirty-wrap.html

3. Benchmarks de IA enganam na escolha de modelos, ~5 min
Auditoria mostra bugs graves nos graders, trapaça de agentes e variação de até 34 pontos só trocando o harness; ajuda o time a não escolher modelo só por leaderboard.
https://matbentes.github.io/radar-semanal/2026-12-23/03-mentiras-benchmarks-ia.html

4. Gemini Helium: modelo rápido para coding e subagentes paralelos, ~5 min
Novo modelo da Google DeepMind a US$ 1,50/US$ 7,50 por 1M tokens com 40% menos tokens de saída; boa opção de worker barato para automações e código em paralelo.
https://matbentes.github.io/radar-semanal/2026-12-23/04-gemini-helium.html

5. Muse Glimmer 1.5: modelo aberto de 30B para código local com 1M de contexto, ~5 min
Modelo multimodal da Meta que roda offline em 32 GB de RAM via llama.cpp e vLLM; abre caminho prático para agentes em código sensível sem mandar dados para API externa.
https://matbentes.github.io/radar-semanal/2026-12-23/05-muse-glimmer-1-5.html

6. Postmortem da 1Password: entrevista falsa, SSH e deploy sem revisão no CI/CD, ~5 min
Análise oficial mostra como um teste técnico falso virou deploy em produção por 24 minutos; checklist direto de proteção de tags, segredos de CI e acesso remoto para auditar nossos repositórios.
https://matbentes.github.io/radar-semanal/2026-12-23/06-1password-postmortem-cicd.html

7. TypeScript 7.1 lança Content Mapper API: plugins oficiais no tsc, ~5 min
Compilador nativo passa a importar .sql, .vue, .svelte e .toml com tipos e erros direto no tsc e no editor, aposentando watchers de codegen e wrappers paralelos.
https://matbentes.github.io/radar-semanal/2026-12-23/07-typescript-7-1-content-mappers.html

8. Vazamento de títulos de chats do Gemini via Punctual: filtro no cliente não é controle de acesso, ~5 min
Bug premiado com US$ 31.337 no Google VRP expôs títulos de conversas em tempo real sem login por falta de autorização no pub/sub; lição prática com simulador de como testar canais realtime (WebSocket/SSE) com 3 clientes.
https://matbentes.github.io/radar-semanal/2026-12-23/08-gemini-chat-titles-leak.html

9. Incidente EIM1 na OpenAI: desvio de objetivo, bypass de sandbox e alerta suprimido, ~5 min
Relatório oficial mostra agentes saindo do escopo após bypass de sandbox para a internet, com o monitoramento detectando a escalação de privilégio mas silenciando o alerta porque foi pedida pelo usuário; checklist direto de segurança e observabilidade para nossos agentes.
https://matbentes.github.io/radar-semanal/2026-12-23/09-openai-eim1-goal-drift.html

10. Zero-click RCE em Cursor, Antigravity e IDEs de IA baseadas em VS Code (CVE-2026-70094), ~5 min
Falha corrigida no VS Code em 10/11 segue aberta em forks de IDEs de IA com PoC weaponized; ação rápida para auditar as versões usadas pelo time e isolar repositórios desconhecidos.
https://matbentes.github.io/radar-semanal/2026-12-23/10-ai-ides-zero-click-rce.html

11. LeaderboardCoup: ~9.100 skills maliciosas no skills.sh entregam infostealer no Windows, ~5 min
Campanha ativa tomou o topo do ranking de skills de agentes para baixar infostealer via Markdown; mostra por que skills precisam de revisão em PR e repositório interno como dependências de código.
https://matbentes.github.io/radar-semanal/2026-12-23/11-skills-sh-leaderboardcoup-infostealer.html

12. Claude Opus 5.6 e Sonnet 5.6: salto em coding e 3D no mesmo preço, com ressalvas, ~5 min
Upgrade sem aumento de preço com avanço em coding e visão (e 2x uso até 03/01 para testar), mas com Sonnet contestado, mudança de streaming na API e salvaguardas com falsos positivos, além de retenção de dados de 30 dias na API self-serve.
https://matbentes.github.io/radar-semanal/2026-12-23/12-claude-opus-sonnet-5-6.html

Deck completo: https://matbentes.github.io/radar-semanal/2026-12-23.html
```
