---
marp: true
theme: radar
paginate: true
title: "Muse Glimmer 1.5: modelo local de 30B com 1M de contexto"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Muse Glimmer 1.5
## Modelo aberto de 30B da Meta para agentes e código local com 1M de contexto

Nota **8,5** · média (~5 min) · Radar Tech, semana de 23/12

---

## O que foi lançado

- **18/12:** Meta AI liberou o **Muse Glimmer 1.5**, modelo denso multimodal (texto, imagem e vídeo) de **30B parâmetros** com pesos abertos na Hugging Face
- **Cabe na máquina:** em **INT4 (~22,1 GiB)** ou **NVFP4 (~21,8 GiB)** com KV-cache 4-bit, roda com **1M de contexto em 32 GB de RAM** (perda média de só 1,3% a 2,0%)
- **Ecossistema aberto:** saiu o runtime open source `muse-inference` + suporte pronto a **llama.cpp**, ExecuTorch, vLLM e SGLang
- **Salto em código e agentes:** **74,1%** no DeepSWE v1.1 (vs 4,4% no 1.0 e 63,0% no Qwen4-35B-A3B), **65,0%** no AutomationBench-AA e **34** no Artificial Analysis Intelligence Index v5.0.2

_Fonte: [Meta AI Research: Muse Glimmer 1.5](https://research.meta.ai/blog/muse-glimmer-1-5) · [Meta AI Dev](https://dev.meta.ai/models/muse-glimmer)_

---

## Por que importa pra empresa

- Permite rodar agentes de código e análise de repositórios grandes **100% local e offline**, sem enviar código proprietário para API externa
- **Velocidade real:** na RTX 5090 (NVFP4), entrega **258 tok/s** em contexto curto e **162 tok/s** em 128K tokens
- **Custo previsível:** para times com código sensível, compliance rígido ou volume alto de tarefas repetitivas, reduz dependência de API paga por token
- **Dá pra testar hoje:** pesos disponíveis na Hugging Face rodando direto via `llama.cpp` ou vLLM

_Fonte: [Meta AI Research: Muse Glimmer 1.5](https://research.meta.ai/blog/muse-glimmer-1-5)_

---

## Contraponto e fontes

- **Requisito de hardware:** na prática exige estação de dev com **24 a 32 GB de VRAM ou memória unificada** (em GPU de 24 GB o contexto cai para 512K); não roda contexto longo em notebook básico de 16 GB
- **Benchmarks:** boa parte dos números vem de avaliações publicadas pela própria Meta (embora o AA Index v5.0.2 seja independente), e modelos locais de 30B ainda perdem para frontier fechados em tarefas abertas complexas

**Fontes**
- [Meta AI Research: Muse Glimmer 1.5](https://research.meta.ai/blog/muse-glimmer-1-5)
- [Meta AI Dev: Muse Glimmer 30B](https://dev.meta.ai/models/muse-glimmer)
