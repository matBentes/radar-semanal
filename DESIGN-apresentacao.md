# Contrato visual dos decks de apresentação

Vale para `slides/AAAA-MM-DD/apresentacao/*.md` e o tema `slides/tema-apresentacao.css` (`radar-apresentacao`). Criado em 16/12/2026 depois do feedback "tá com cara de IA", seguindo as skills [interface-com-gosto-para-agentes](https://github.com/matBentes/company-knowledge/blob/main/skills/ui-e-design/interface-com-gosto-para-agentes/SKILL.md) e [frontend-sem-ai-slop](https://github.com/matBentes/pesquisa-fabrica-agentes/tree/main/skills-candidatas/frontend-sem-ai-slop).

## Referências (o que se aproveita de cada uma)
- [Butterick, Practical Typography: Presentations](https://practicaltypography.com/presentations.html): slide não é documento; pouco texto, tipo grande, o texto explicativo fica na fala.
- [Garr Reynolds, Presentation Zen](https://www.presentationzen.com/): uma ideia por slide, imagem no lugar de lista, muito espaço vazio.
- [Método Takahashi](https://en.wikipedia.org/wiki/Takahashi_method): a frase curta e grande como slide inteiro (slides de número, citação e fecho).
- [IBM Plex](https://www.ibm.com/plex/): família com sans e mono desenhadas juntas, aberta e servida pelo Google Fonts (funciona no PDF da CI).

## Regras
- **Paleta:** papel `#f7f6f2`, tinta `#1a1a18`, cinza `#6e6d66`, linha `#d9d7cf` e uma só cor de destaque `#b23a14` (números grandes e alertas). Sem gradiente.
- **Fontes:** IBM Plex Sans (texto) e IBM Plex Mono (código, legendas, referências). Máximo 2.
- **Escala:** 18 / 26 / 40 / 60 / 128 px. Espaçamento 8 / 16 / 24 / 40 / 64 px. Alinhamento à esquerda, margem de 80 px.
- **Slide padrão:** título que afirma algo (não rótulo) + uma imagem grande real (print do artigo, gráfico, frame de palestra, saída de terminal). No máximo uma frase de apoio.
- **Tipos de slide:** `capa`, imagem (padrão), `numero`, `citacao`, código/terminal, `frase`, `referencias`.
- **Fontes citadas:** só no slide final "Referências", numeradas. No corpo, `[n]` quando precisar, e no máximo uma legenda discreta embaixo do print.
- **O texto explicativo** (contexto, ressalvas, checklist) vai nas notas `<!-- FALA (Ns): ... -->`.

## O que NÃO deve parecer
Template de IA: texto pequeno em caixa alta acima do título ("O GANCHO"), fileira de 3 ou 4 cards com número, listas de 3 bullets em todo slide, barra colorida lateral, moldura de navegador falsa, emojis, gradiente, rodapé de fonte em todo slide, títulos-rótulo ("Contexto", "Conclusão", "Checklist de segunda-feira").
