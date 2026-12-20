---
marp: true
theme: radar
paginate: true
title: "Gemini Helium: modelo rápido para coding e subagentes"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Gemini Helium
## Modelo rápido da Google DeepMind para coding e subagentes paralelos

Nota **8,5** · média (~5 min) · Radar Tech, semana de 23/12

---

## O que foi lançado

- **18/12:** Google DeepMind lançou o **Gemini Helium**, focado em velocidade, eficiência e alto volume de chamadas
- **Preço e janela:** **US$ 1,50 / US$ 7,50** por milhão de tokens (entrada / saída) e **1 milhão de tokens** de contexto
- **Disponível hoje:** Gemini API, Google AI Studio, Google Antigravity e app Gemini
- **Eficiência:** no thinking padrão, iguala a inteligência do Gemini Hydrogen usando **mais de 40% menos tokens de saída**
- **Benchmarks públicos:** **52,0%** no Zapier AutomationBench v1.5, **55** no Artificial Analysis Intelligence Index v5.1 (xhigh) e **1.755** no Code Arena WebDev

_Fonte: [Google Blog: Introducing Gemini Helium](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/) · [@GoogleDeepMind](https://x.com/GoogleDeepMind/status/2133963958016999919)_

---

## Por que importa pra empresa

- Em fluxos com agentes e subagentes paralelos, usar modelo frontier grande em tudo sai caro e lento
- **Redução de custo:** em testes de live coding do Google, caiu **20% a 30%** no custo estimado e **40%** em cancelamentos ou reverts de edições
- **Menos desperdício:** reduziu em **54%** releituras repetidas de arquivos em código existente
- **Na prática:** encaixa como modelo worker para buscas em repo, fixes pontuais, PRs de backend e QA paralelo, deixando modelos maiores só para planejamento

_Fonte: [Google Blog: Introducing Gemini Helium](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/)_

---

## Contraponto e fontes

- **Contraponto:** parte relevante das métricas de coding (40% menos reverts, 54% menos releituras e TrustyWebBench v1.8) vem de evals internos do próprio Google
- **Peso do harness:** no SWE-sweep, o Helium faz **9,1%** com mini-SWE e **18,9%** com o Antigravity CLI rodando subagentes paralelos, reforçando o alerta da pauta 2 de testar no nosso próprio fluxo

**Fontes**
- [Google Blog: Introducing Gemini Helium](https://blog.google/innovation-and-ai/models-and-research/gemini-models/introducing-gemini-helium/)
- [Post do @GoogleDeepMind no X](https://x.com/GoogleDeepMind/status/2133963958016999919)
