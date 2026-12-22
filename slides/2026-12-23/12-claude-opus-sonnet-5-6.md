---
marp: true
theme: radar
paginate: true
title: "Claude Opus 5.6 e Sonnet 5.6: salto em coding e 3D, com contrapontos"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 12. Claude Opus 5.6 e Sonnet 5.6
## Salto em coding, visão e 3D no mesmo preço, com ressalvas reais

Nota **8,5** · média (~5 min) · Semana de 23/12/2026

---

## O que mudou (21/12/2026)

- **Mesmo preço por token** da linha 5.5, com **Sonnet 5.6** virando padrão no plano gratuito e **limite de uso até 2x** nos planos pagos até 03/01/2027 (Fast mode do Opus 5.6 no Google Cloud a US$ 8/US$ 40 por 1M tokens)
- **Benchmarks divulgados pela Anthropic:**
  - **FrontierCode 2.0 Main:** Opus 5.6 faz **57,6%** e Sonnet 5.6 faz **52,1%** (vs 44,1% GPT-6.3 Astra e 46,2% Gemini 4 Neon)
  - **Terminal-Bench 4.1:** Opus 5.6 chega a **73,0%** e Sonnet 5.6 a **67,9%** (vs 67,3% GPT-6.3 Astra)
  - **AA Intelligence Index v5.1:** Opus 5.6 marca **65** (vs 61 GPT-6.3 Astra)
- **Visão, espaço e auto-checagem:** melhor em front-end, leitura de gráficos densos e simulações; estreia do **Claude 3D Builds** (beta) e guia prático de Addy Osmani no `claude.dev`

_Fontes: [Anthropic](https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6) · [Claude Dev Blog](https://claude.dev/blog/getting-the-most-out-of-opus-5-6/)_

---

## Por que importa pra empresa (e dá pra mostrar)

- **Troca direta sem aumentar custo de API:** times que já usam Opus 5.5 em coding agents ganham mais verificação automática de tarefas longas ("entregue o problema inteiro e um jeito de testar")
- **Front-end e UI/UX:** melhora em percepção visual e screenshots ajuda a iterar layouts, protótipos e animações direto a partir de rascunhos
- **Dá pra testar hoje com folga:** a janela de 2x de uso até 03/01 permite rodar testes A/B em tarefas reais do nosso repositório antes de decidir troca de modelo padrão

_Fontes: [Anthropic](https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6) · [Guia prático (Addy Osmani)](https://claude.dev/blog/getting-the-most-out-of-opus-5-6/)_

---

## Contraponto e fontes

- **Sonnet 5.6 contestado:** @swyx apontou que o Sonnet 5.6 ficou abaixo da tendência e é dominado na curva de Pareto pelo próprio Opus na faixa de custo; benchmarks iniciais são da própria Anthropic
- **Quebra de UX na API:** @ClaudeDevs confirmou que resumos de *thinking* deixaram de fazer streaming e agora chegam só ao fim de cada bloco (quem exibe progresso precisa ajustar o cliente)
- **Salvaguardas rígidas com falsos positivos:** a Anthropic redireciona requisições sensíveis em cibersegurança, criptografia, biologia e pré-treino de LLMs para modelos anteriores, gerando críticas de devs e pesquisadores
- **Reação em 22/12:** Simon Willison diz que o lançamento ficou ofuscado pelas novas políticas de uso; Gergely Orosz relata recusas em trabalho básico com LLMs e segurança. Validar nosso fluxo real e manter modelo alternativo
- **Retenção de dados (22/12):** no self-serve da API o Opus 5.6 guarda dados por 30 dias; ZDR só no enterprise ou via Verification Portal. Checar contrato antes de mandar código sensível

**Fontes**
- [Anthropic: Claude Opus 5.6 and Claude Sonnet 5.6](https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6)
- [Claude Dev Blog: Getting the most out of Opus 5.6](https://claude.dev/blog/getting-the-most-out-of-opus-5-6/)
- [Crítica de @swyx no X](https://x.com/swyx/status/2135134970553528709) · [Mudança na API (@ClaudeDevs)](https://x.com/ClaudeDevs/status/2135133028045173113)
- [Simon Willison](https://simonwillison.net/2026/Dec/21/claude-5-6/) · [@GergelyOrosz](https://x.com/GergelyOrosz/status/2135296311956054179) · [Latent Space AINews](https://latent.space/p/ainews-claude-opus-sonnet-5-6/) · [Retenção de dados](https://claude.com/changelog/claude-opus-5-6-data-retention)
