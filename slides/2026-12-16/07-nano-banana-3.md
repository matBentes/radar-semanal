---
marp: true
theme: radar
paginate: true
title: "Nano Banana 3: edição por camadas e SVG editável direto da API"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Nano Banana 3
## Edição por camadas e SVG editável direto da API

Nota **8,5** · média (~5 min) · Radar Tech, semana de 16/12

---

## O que é

- Lançado em 08/12 pelo Google DeepMind, posicionado como modelo de **edição**
- Isolar objetos, separar a cena em camadas, fundo transparente, exportação até 8K
- `imageConfig.task: "SVG_LAYERING"` devolve SVG com **texto vivo**, camadas nomeadas e rasters embutidos, mais um PNG de preview
- Limites: só uma rodada (single-turn), timeout de 300 s ou mais, rasters das camadas até 2K

_Fontes: [Google Cloud Blog](https://cloud.google.com/blog/topics/developers-practitioners/devs-guide-to-nano-banana-3) · [Docs Google Cloud](https://docs.cloud.google.com/gemini/platform/models/capabilities/svg-layering)_

---

## Por que importa pra empresa

- Para UI/UX e marketing: texto trocável por idioma ou campanha **sem nova chamada** ao modelo
- Decomposição de camadas por prompt, sem parâmetro extra
- Dá pra demonstrar ao vivo: gerar um banner e editar o título no SVG
- Segundo o Latent Space: Figma e Adobe entre parceiros de lançamento

---

## Fontes

- [Google Cloud Blog: Devs guide to Nano Banana 3](https://cloud.google.com/blog/topics/developers-practitioners/devs-guide-to-nano-banana-3)
- [Google Cloud Docs: Generate editable layered SVGs with Gemini](https://docs.cloud.google.com/gemini/platform/models/capabilities/svg-layering)
- [Latent Space: Nano Banana 3, Editability is All You Need](https://www.latent.space/p/ainews-nano-banana-3-editability-is-all-you-need)
- [Post do @GoogleDeepMind no X](https://x.com/GoogleDeepMind/status/2130701692882534741)
