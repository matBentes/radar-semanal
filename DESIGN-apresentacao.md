# Contrato visual dos decks de apresentação

Vale para `slides/AAAA-MM-DD/apresentacao/*.md` e o tema `slides/tema-apresentacao.css` (`radar-apresentacao`). Criado em 16/12/2026 depois do feedback "tá com cara de IA", seguindo as skills [interface-com-gosto-para-agentes](https://github.com/matBentes/company-knowledge/blob/main/skills/ui-e-design/interface-com-gosto-para-agentes/SKILL.md) e [frontend-sem-ai-slop](https://github.com/matBentes/pesquisa-fabrica-agentes/tree/main/skills-candidatas/frontend-sem-ai-slop).

## Referências (o que se aproveita de cada uma)
- [Butterick, Practical Typography: Presentations](https://practicaltypography.com/presentations.html): slide não é documento; pouco texto, tipo grande, o texto explicativo fica na fala.
- [Garr Reynolds, Presentation Zen](https://www.presentationzen.com/): uma ideia por slide, imagem no lugar de lista, muito espaço vazio.
- [Método Takahashi](https://en.wikipedia.org/wiki/Takahashi_method): a frase curta e grande como slide inteiro (slides de número, citação e fecho).
- [IBM Plex](https://www.ibm.com/plex/): família com sans e mono desenhadas juntas, aberta e servida pelo Google Fonts (funciona no PDF da CI).

## Regras
- **Paleta (refeita em 16/12 depois do feedback "as cores ainda não estão boas"):** a anterior (fundo creme `#f7f6f2` com destaque terracota `#b23a14`) é justamente a "paleta padrão de IA" descrita nas skills de [ui-e-design](https://github.com/matBentes/company-knowledge/tree/main/skills/ui-e-design). A nova sai da seção de cores do [DESIGN.md da IBM em VoltAgent/awesome-design-md](https://github.com/VoltAgent/awesome-design-md/blob/main/design-md/ibm/DESIGN.md) (Carbon), a mesma família da fonte IBM Plex:
  - fundo branco `#ffffff`, superfície `#f4f4f4` (fundo de código inline)
  - tinta `#161616` (18,1:1 sobre o fundo), texto secundário `#525252` (7,8:1), linha e moldura de print claro `#e0e0e0`
  - destaque azul `#0f62fe` só nos números grandes (5,0:1); links `#0043ce` (7,8:1)
  - alerta `#da1e28` só na célula de tabela que marca risco (5,0:1), como cor de estado
  - terminal e capa: fundo `#161616`, texto `#f4f4f4` (16,5:1), texto apagado `#c6c6c6` (10,6:1), destaque no terminal `#78a9ff` (7,7:1)
  - capa escura (superfície inversa da mesma paleta), pra abrir cada deck com contraste
  - print de fundo escuro leva moldura `#161616` (classe `escuro`); print claro leva moldura `#e0e0e0`
  - modo: só claro, com a capa escura. Sem gradiente.
- **Fontes:** IBM Plex Sans (texto, legendas, legendas de print, referências) e IBM Plex Mono só em código e terminal. Máximo 2.
- **Escala:** 18 / 26 / 40 / 60 / 128 px. Espaçamento 8 / 16 / 24 / 40 / 64 px. Alinhamento à esquerda, margem de 80 px.
- **Slide padrão:** título que afirma algo (não rótulo) + uma imagem grande real (print do artigo, gráfico, frame de palestra, saída de terminal). No máximo uma frase de apoio.
- **Tipos de slide:** `capa`, imagem (padrão), `numero`, `citacao`, código/terminal, `frase`, `referencias`.
- **Fontes citadas:** só no slide final "Referências", numeradas. No corpo, `[n]` quando precisar, e no máximo uma legenda discreta embaixo do print.
- **O texto explicativo** (contexto, ressalvas, checklist) vai nas notas `<!-- FALA (Ns): ... -->`.

## O que NÃO deve parecer
Template de IA: texto pequeno em caixa alta acima do título ("O GANCHO"), fileira de 3 ou 4 cards com número, listas de 3 bullets em todo slide, barra colorida lateral, moldura de navegador falsa, emojis, gradiente, fundo creme com destaque terracota ou tomate, mono em legenda pequena, metadados separados por ponto médio, rodapé de fonte em todo slide, títulos-rótulo ("Contexto", "Conclusão", "Checklist de segunda-feira").
