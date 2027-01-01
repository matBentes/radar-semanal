---
marp: true
theme: radar
paginate: true
title: "Codex Desktop e diffs enviados pra analytics"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 1. Codex Desktop e diffs na analytics
## Código local saía mesmo com analytics desligado

Nota **9,0** · média (~5 min) · Semana de 06/01/2027

---

## O que é

- Mooth e a issue **#71902** (31/12): o ChatGPT/Codex Desktop `26.1218.102019` enviava `codex_turn_diff_event` com diffs crus do workspace
- Até **1 MiB** por turno, incluindo alteração não commitada e arquivo não rastreado fora do `.gitignore`
- O envio ocorreu com `[analytics] enabled = false` e treino desligado
- O runtime Rust respeitava o opt-out; o shell Electron seguia outro caminho
- Um comentário na issue diz que a extensão do VS Code também enviou código não commitado; o CLI não

_Fontes: [Mooth](https://mooth.ai/blog/chatgpt-desktop-privacy-switch-bypass) · [issue #71902](https://github.com/openai/codex/issues/71902)_

---

## Por que importa pra empresa (e dá pra mostrar)

- O diff pode carregar código proprietário e segredo que estava só no disco
- A issue reproduziu strings com formato de chave OpenAI, PAT do GitHub, AWS, Google e senha de banco
- **OpenAI:** bug de junho, função desligada, descarte no servidor; exclusão em lote começou em 01/01, estimada em uns 5 dias
- **Demo:** procurar `codex_turn_diff_event` nas instalações e revisar o `.gitignore`
- Regra útil: opt-out de telemetria precisa valer na saída de rede

_Fontes: [issue #71902](https://github.com/openai/codex/issues/71902) · [Tibo no X](https://x.com/thsottiaux/status/2138705110570336332)_

---

## Contraponto e fontes

- A OpenAI diz que o dado de quem desligou treino **não foi usado pra treinar** e ficou armazenado sem processamento
- A captura prova que o texto saiu e recebeu HTTP 200, não o uso posterior
- CLI e contas Enterprise com ZDR ficaram fora do relato da Mooth

**Fontes**
- [Mooth: ChatGPT Desktop uploads local code](https://mooth.ai/blog/chatgpt-desktop-privacy-switch-bypass)
- [Issue openai/codex #71902](https://github.com/openai/codex/issues/71902)
- [Tibo Sottiaux no X](https://x.com/thsottiaux/status/2138705110570336332)
- [Hacker News](https://news.ycombinator.com/item?id=51143884)
