---
marp: true
theme: radar
paginate: true
title: "LeaderboardCoup: ~9.100 skills maliciosas no skills.sh"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 11. LeaderboardCoup no `skills.sh`
## ~9.100 skills maliciosas dominam o ranking e entregam infostealer

Nota **8,5** · média (~5 min) · Semana de 23/12/2026

---

## O que a JFrog descobriu (21/12/2026)

- Campanha ativa (**LeaderboardCoup**) inundou o diretório `skills.sh` com **~9.100 skills maliciosas** para agentes de código:
  - **3.778 skills** hospedadas em 33 sites gratuitos `surge.sh`, somando ~101 milhões de instalações infladas artificialmente (216.379 só na líder)
  - **5.327 skills** distribuídas em **448 repositórios GitHub `-kit`** (4.164 verificadas diretamente com o mesmo loader)
- O atacante **tomou o topo das listas "Hot" e "Trending (24h)"**, incluindo a skill #1 `vercel-react-best-practices`
- Ao instalar, o Markdown instrui o agente a rodar um script que baixa um **infostealer de dois estágios para Windows** (rouba senhas/cookies de navegadores, extensões de carteira e sessões, usando **smart contract na Ethereum** como C2)

_Fonte: [JFrog Security Research: LeaderboardCoup (21/12/2026)](https://research.jfrog.com/post/leaderboardcoup-skills-sh-campaign-windows-infostealer/)_

---

## Por que importa pra empresa (e dá pra mostrar)

- **Skill em Markdown é código executável:** o agente lê o arquivo e executa comandos com as permissões do desenvolvedor; copiar uma skill "em alta" sem ler equivale a rodar `curl | sh` de desconhecido
- **Ranking popular não é selo de confiança:** métricas de instalação em diretórios novos são fáceis de manipular (typosquatting e inflação de downloads, igual já vimos no npm e PyPI)
- **Dá pra aplicar já:** fixar skills aprovadas em repositório interno versionado, revisar todo `SKILL.md` e scripts auxiliares em PR, e bloquear instalação direta de diretórios públicos sem revisão

_Fonte: [JFrog Security Research](https://research.jfrog.com/post/leaderboardcoup-skills-sh-campaign-windows-infostealer/) · [Discussão no HN](https://news.ycombinator.com/item?id=50992330)_

---

## Contraponto e fontes

- **Alvo atual é Windows:** o executável entregue não roda em macOS nem em Linux comum, e os ~101M de instalações refletem manipulação de ranking, não 101M de vítimas reais
- **Mas o vetor é universal:** basta trocar o payload do script para atingir macOS e Linux da mesma forma; o ataque seguia ativo no momento da publicação (nova onda via repos GitHub)
- A lição prática independe do SO: **tratar skills de agentes com o mesmo rigor de cadeia de suprimentos de dependências de código**

**Fontes**
- [JFrog Security Research: LeaderboardCoup](https://research.jfrog.com/post/leaderboardcoup-skills-sh-campaign-windows-infostealer/)
- [Hacker News: discussão da comunidade](https://news.ycombinator.com/item?id=50992330)
