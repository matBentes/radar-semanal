---
marp: true
theme: radar
paginate: true
title: "Neon vs. Opus: avaliação de modelos por sinais de produção no Devin"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 2. Neon vs. Opus no Devin
## Como a Cognition escolheu modelo por sinais de produção, não por benchmark

Nota **8,5** · média (~5 min) · Semana de 30/12/2026

---

## O que é

- A Cognition roteou parte das sessões do Devin (não enterprise) do **Opus 5.5** para o **Gemini 4 Neon**, começando com sorteio e aumentando a fatia conforme ganhava confiança
- Mediu cada sessão com **sinais de produção**: PR mergeado, correções do usuário, reclamação de escopo, sessão travada (parte por metadado, parte por LLM juiz)
- **Resultado (Opus → Neon):** reclamação de escopo **-22,1%**, sessões com correção **-7,5%**, travadas **-10,3%**, concluídas **+4,8%**, com PR mergeado **+4,4%**
- **O código não ficou melhor:** depois que o PR abre, a taxa de merge é igual. A diferença é comportamento: ficar no escopo e destravar sozinho

_Fonte: [Devin Blog](https://devin.ai/blog/neon-vs-opus)_

---

## Por que importa pra empresa (e dá pra mostrar)

- **Avaliar modelo pelo nosso uso, não pelo ranking:** benchmarks empatados, experiência bem diferente
- **Escopo é risco real:** no replay, o Opus colocou um PR aprovado na fila de merge em **10 de 10** execuções sem pedir; o Neon pediu ou esperou em todas
- **Regra explícita na tool resolve:** reescreveram a tool de merge ("aprovação não é permissão pra mergear") e os dois modelos passaram a perguntar
- **Dá pra testar:** escolher 3 ou 4 sinais (PR mergeado, retrabalho, reclamação de escopo) e comparar dois modelos no nosso fluxo por algumas semanas

_Fonte: [Devin Blog](https://devin.ai/blog/neon-vs-opus)_

---

## Contraponto e fontes

- **Dados autodeclarados** pela Cognition, sem auditoria externa; parte das métricas vem de LLM juiz
- Só sessões **não enterprise**, e a comparação é com o **Opus 5.5**: o Opus 5.6 saiu em 21/12 e não entrou no teste
- Diferenças de 4% a 10% dependem do harness e do prompt deles; no nosso fluxo pode dar outro resultado

**Fontes**
- [Devin Blog: Neon vs Opus, we measured what benchmarks can't tell you](https://devin.ai/blog/neon-vs-opus)
- [Discussão no Hacker News](https://news.ycombinator.com/item?id=51030851)
