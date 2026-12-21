---
marp: true
theme: radar
paginate: true
title: "Zero-click RCE em Cursor, Antigravity e IDEs de IA (CVE-2026-70094)"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 10. Zero-click RCE em IDEs de IA
## Abrir uma pasta dispara código antes do aviso de confiança

Nota **9,0** · média (~5 min) · Semana de 23/12/2026

---

## O que aconteceu (CVE-2026-70094)

- A Microsoft corrigiu em **10/11/2026** (VS Code 1.145.3, `vscode#347423`) uma falha no **JavaScript Debugger** embutido que permitia a um repositório definir um programa para rodar ao abrir a pasta, **antes do Restricted Mode perguntar se você confia nos arquivos**
- A Pluto Security testou 5 IDEs de IA baseadas em VS Code semanas depois e encontrou **forks ainda vulneráveis**, além de um **PoC weaponized** já circulando:
  - **Cursor (Anysphere):** vulnerável na 3.34.14 (testada em 13/12; reportado via HackerOne em 14/12)
  - **Google Antigravity IDE:** vulnerável na 2.8.0 (baseado em VS Code **~40 versões atrás**; correção em andamento)
  - **Posit Positron:** vulnerável na 2026.11.1-4 (confirmado pela Posit)
  - **Cognition Devin Desktop:** corrigido na 3.17.16 (08/12) · **Amazon Kiro:** 1.7.25 já traz o componente corrigido

_Fonte: [Pluto Security: Exploited&Behind (21/12/2026)](https://pluto.security/blog/ai-ides-zero-click-rce/)_

---

## Por que importa pra empresa (e dá pra mostrar)

- **Fork de open source acumula dívida de segurança:** times de IDEs de IA correm para entregar features de agentes e atrasam o merge de patches críticos do VS Code upstream
- **Máquina de dev é o alvo mais valioso:** guarda código-fonte, chaves SSH, tokens de nuvem e acesso a produção; "só abri o repo pra dar uma olhada" vira execução remota sem clique
- **Dá pra checar em 2 minutos no time:** inspecionar o `product.json` de cada IDE baseada em VS Code para ver a versão base do upstream e abrir repositórios desconhecidos apenas no navegador ou em VM descartável até o patch sair

_Fonte: [Pluto Security](https://pluto.security/blog/ai-ides-zero-click-rce/) · [Discussão no HN](https://news.ycombinator.com/item?id=50997945)_

---

## Contraponto e fontes

- **Patch upstream existe desde 10/11:** quem usa VS Code oficial atualizado (1.145.3+) ou Devin Desktop (3.17.16+) já está protegido
- **Versões testadas entre 30/11 e 13/12:** vale confirmar se Cursor, Antigravity ou Positron já publicaram atualização de emergência após a divulgação de 21/12; além disso, a Pluto Security é vendor de segurança
- Mesmo após o patch deste CVE, a lição estrutural fica: **auditar a versão upstream das IDEs de IA faz parte da higiene de segurança do time**

**Fontes**
- [Pluto Security: Cursor and All Major AI IDEs Are Vulnerable to Zero-Click RCE](https://pluto.security/blog/ai-ides-zero-click-rce/)
- [Hacker News: discussão técnica](https://news.ycombinator.com/item?id=50997945)
