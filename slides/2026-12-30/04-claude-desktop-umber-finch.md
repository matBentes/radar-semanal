---
marp: true
theme: radar
paginate: true
title: "Claude Desktop e o módulo cifrado Umber Finch"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 4. Claude Desktop e o módulo Umber Finch
## Código cifrado, ligado pelo servidor, pra fingerprint do dispositivo

Nota **8,5** · média (~5 min) · Semana de 30/12/2026

---

## O que é

- Teardown do **LiteLoaderCC** (25/12): o Claude Desktop trazia `umber-finch.bin`, **~255 KB cifrados** (AES-256-GCM), sem chave local
- ~30 s após o login, o servidor manda **a lista de campos** (26 na captura) e **a chave**; abre um **WebAssembly** que coleta dados do sistema e devolve um **relatório cifrado**
- Ligado por **feature flag remota**, sem opção pro usuário
- **Anthropic confirmou** (Addy Osmani, 27/12): teste contra farms de contas e revenda, **não lia chats**, já **desligado**; a 20.3155.2 não traz mais o módulo

_Fontes: [Addy Osmani no X](https://x.com/addyosmani/status/2137276318526148657) · [LiteLoaderCC](https://github.com/LiteLoaderCC/claude-risk-control-report/tree/main/evidence/umber-finch)_

---

## Por que importa pra empresa (e dá pra mostrar)

- Máquina de dev tem **chave SSH, credencial de nuvem, kubeconfig**: app de IA desktop é software com acesso a tudo isso
- **Política mínima:** inventário dos apps de IA instalados, aprovação, versão gerenciada (MDM) ou contrato enterprise com cláusula de telemetria
- **Monitorar egress** e ter um dono que acompanha changelog e incidentes de cada fornecedor
- **Demo:** abrir o relatório e seguir o fluxo login → token → chave → wasm → relatório cifrado

_Fonte: [relatório do LiteLoaderCC](https://github.com/LiteLoaderCC/claude-risk-control-report)_

---

## Contraponto e fontes

- **"Trojan que lê teclas" é exagero:** contagem de atividade de teclado e mouse em 5 s, nada que leia chat
- **153 consultas / 136 campos** vieram de rodar o programa **offline**; o pedido real capturado tinha **26 itens**
- Fingerprint anti-abuso é comum (anti-cheat, antifraude); o problema é o **segredo**. Falta a Anthropic dizer quantas contas e quais dados saíram

**Fontes**
- [Addy Osmani (Anthropic) no X](https://x.com/addyosmani/status/2137276318526148657)
- [LiteLoaderCC: evidências do umber-finch](https://github.com/LiteLoaderCC/claude-risk-control-report/tree/main/evidence/umber-finch)
- [AI Frontier Post: Anthropic confirma o device check](https://aifrontierpost.com/articles/anthropic-claude-desktop-umber-finch-device-check-dec27/)
- [Discussão no Hacker News](https://news.ycombinator.com/item?id=51080837)
