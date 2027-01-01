---
marp: true
theme: radar
paginate: true
title: "37signals e a chave de billing no código público"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 3. 37signals e a chave de billing
## Chave no código público do Fizzy abriu dados de contas

Nota **8,5** · média (~5 min) · Semana de 06/01/2027

---

## O que é

- Em 30/12, alguém de fora usou uma chave interna e leu detalhes de **75.868** contas no billing da 37signals
- A chave estava no código público do Fizzy desde 02/12/2025
- Em 03/12/2025 o scanner apontou a chave; ela foi marcada como só de desenvolvimento e o merge saiu dois minutos depois, sem revisão
- A chave valia em produção, funcionava de qualquer rede e abria contas de todos os produtos
- Não saíram senhas nem número completo de cartão; saíram nome, e-mail e, em algumas contas, dados parciais de cobrança

_Fonte: [37signals: post-mortem de 30/12](https://37signals.com/notice/2026-12-30/post-mortem)_

---

## Por que importa pra empresa (e dá pra mostrar)

- Segredo em repositório público vira incidente de dado de cliente, não só de código
- O ponto fraco foi a exceção: a chave foi vista e liberada sem um teste em produção
- **Demo:** revisar exceções do scanner de segredo, separar chave de dev e de produção e limitar chave interna à rede da empresa
- Depois do incidente, a 37signals parou de aceitar nota no código que manda o scanner ignorar chave

_Fonte: [37signals: post-mortem de 30/12](https://37signals.com/notice/2026-12-30/post-mortem)_

---

## Contraponto e fontes

- A lição de não commitar segredo é antiga; o que vale mostrar é a exceção sem verificação
- O relato é da própria empresa. Os logs detalhados cobrem cerca de um mês, então uso anterior a 30/12 não está descartado
- Contagens de tráfego desde novembro de 2025 não mostraram padrão parecido com o de 30/12

**Fontes**
- [37signals: How we exposed customer account details on December 30](https://37signals.com/notice/2026-12-30/post-mortem)
- [Hacker News](https://news.ycombinator.com/item?id=51147603)
