---
marp: true
theme: radar
paginate: true
title: "Node.js 26.15.1: falha crítica no JSON.parse() (CVE-2026-143945)"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Node.js 26.15.1 e CVE-2026-143945
## Falha crítica de corrupção de memória no `JSON.parse()` com risco de RCE e DoS

Nota **9,0** · média (~5 min) · Radar Tech, semana de 23/12

---

## O que aconteceu

- **CVE-2026-143945 (Crítica):** corrupção de memória no parser JSON do **V8 14.6**, empacotado em toda a linha **Node.js 26.x** (até 26.15.0) e **27 alpha** (até 27.0.0-alpha.0.3.0)
- Um JSON malformado e profundamente aninhado dispara `SyntaxError`, mas deixa a memória interna do processo corrompida
- **`try/catch` não protege:** frameworks com body parser JSON continuam vulneráveis
- **Impacto:** derruba o processo (DoS) e tem **exploit de execução remota de código (RCE)** reproduzido pelo time de segurança do Node.js contra o binário oficial 26.15.0
- Reportada por Tyler Nighswander em colaboração com Claude e Anthropic Research; correção backportada do V8 (`c00d450dc609`, PR `#68338`)

_Fonte: [Node.js Security Advisory](https://nodejs.org/en/blog/vulnerability/december-2026-json-parse-vulnerability)_

---

## Por que importa pra empresa (ação imediata)

- **Quem precisa agir hoje:** qualquer API, backend, container Docker, runner de CI ou ambiente local rodando **Node.js 26.x** abaixo de **26.15.1**
- **Quem não é afetado:** Node.js **22**, Node.js **24** e **Bun** usam versões mais antigas do V8 ou outra engine
- **Vercel:** aplicou o patch automático em todas as **19 regiões** de Functions e Builds sem exigir redeploy, mas **Sandboxes antigos e runtimes self-managed** exigem atualização manual
- **Dá pra checar ao vivo:** rodar `node --version`, revisar `FROM node:26` nos Dockerfiles, atualizar para **26.15.1+** e reiniciar todos os processos

_Fonte: [Node.js Security Advisory](https://nodejs.org/en/blog/vulnerability/december-2026-json-parse-vulnerability) · [Vercel Security Bulletin](https://vercel.com/kb/bulletin/node-js-json-parse-vulnerability-cve-2026-143945)_

---

## Contraponto e fontes

- O exploit de RCE entregue ao projeto exigiu **3 condições juntas**: endpoint que devolve o JSON parseado na resposta, binário oficial exato (26.15.0) e conexão direta sem proxy reverso HTTP (com **nginx** na frente, o PoC não rodou)
- Mesmo sem essas condições, o **crash (DoS) funciona atrás de nginx** e outros caminhos de exploração podem existir; atualizar para **26.15.1** é a única correção real
- Times ainda nas linhas LTS **22 ou 24** não precisam correr, só evitar subir imagens 26 antigas

**Fontes**
- [Node.js: Node.js 26.15.1 fixes a critical vulnerability in JSON.parse](https://nodejs.org/en/blog/vulnerability/december-2026-json-parse-vulnerability)
- [Vercel KB: Node.js security advisory (CVE-2026-143945)](https://vercel.com/kb/bulletin/node-js-json-parse-vulnerability-cve-2026-143945)
- [@rauchg no X](https://x.com/rauchg/status/2134495279487549595)
