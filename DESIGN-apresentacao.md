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
  - destaque azul `#0f62fe` só nos números grandes (5,0:1); links `#0043ce` (7,8:1). Desde 16/12 cada deck tem seu destaque (ver tabela abaixo); o azul é o padrão e o do deck 02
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

## Cor de destaque por deck (16/12, pedido "para cada slide de assunto diferente seria bom escolher uma cor diferente do design.md")
Cada deck trata de um assunto e ganha uma cor de destaque própria, da mesma família Carbon do [DESIGN.md da IBM](https://github.com/VoltAgent/awesome-design-md/blob/main/design-md/ibm/DESIGN.md). Fundo branco, tinta, neutros, tipografia e layout não mudam. A cor entra nos números grandes, nos links (Referências e corpo), no sublinhado dos links, no destaque dentro do terminal e na linha acima do autor na capa escura.

Implementação: a classe `cor-<nome>` vai no comentário `<!-- _class: ... -->` de cada slide do deck e define as variáveis `--destaque`, `--link`, `--link-linha` e `--terminal-destaque` em `slides/tema-apresentacao.css`. O destaque e o link usam tons escuros (60/70), com AA sobre branco; o terminal e a capa escura usam o tom 40 do mesmo matiz, com AA sobre `#161616`.

| Deck | Cor (Carbon) | Classe | Destaque (número) | Contraste no branco | Link | Contraste no branco | Terminal e capa (tom claro) | Contraste sobre #161616 |
|---|---|---|---|---|---|---|---|---|
| 01 Agent skills em produção | roxo | `cor-roxo` | `#8a3ffc` | 5,0:1 | `#6929c4` | 7,7:1 | `#be95ff` | 7,7:1 |
| 02 Vercel, estado da IA | azul | `cor-azul` | `#0f62fe` | 5,0:1 | `#0043ce` | 7,8:1 | `#78a9ff` | 7,7:1 |
| 03 Incidente na HashiCorp | vermelho | `cor-vermelho` | `#da1e28` | 5,0:1 | `#a2191f` | 7,8:1 | `#ff8389` | 7,6:1 |
| 04 Menos harness, mais modelo | verde-água (teal) | `cor-verde-agua` | `#007d79` | 5,0:1 | `#005d5d` | 7,7:1 | `#08bdba` | 7,8:1 |
| 08 Migração com ast-grep | verde | `cor-verde` | `#198038` | 5,0:1 | `#0e6027` | 7,7:1 | `#42be65` | 7,6:1 |
| 09 orjson, vulnerabilidades | magenta | `cor-magenta` | `#d02670` | 5,0:1 | `#9f1853` | 7,7:1 | `#ff7eb6` | 7,7:1 |
| 10 P-256 | laranja | `cor-laranja` | `#ba4e00` | 5,0:1 | `#8a3800` | 7,9:1 | `#ff832b` | 7,4:1 |

Critério da escolha: vermelho no incidente de segurança (03); azul, a cor da marca, no relatório da Vercel (02); as outras cores distribuídas sem repetir. O deck 10 usa laranja justamente porque o vermelho `#da1e28` continua sendo a cor de alerta na tabela de CAs com P-256, e o laranja não se confunde com ele. O alerta não muda de cor por deck.

Observação: o detector `impeccable detect` marca texto roxo como possível sinal de IA (`ai-color-palette`). O roxo aqui é chapado, sem gradiente, é o purple 60 do Carbon e entra como uma das cores por assunto pedidas pelo Mateus. A checagem deixa de contar quando um `DESIGN.md` declara essa cor.

## Fundo colorido nos slides de impacto (16/12 12:12, Mateus: "Número grande, citação e fecho com fundo na cor do deck, o resto branco")
Os slides de número grande (`section.numero`), citação (`section.citacao`) e frase de fecho (`section.frase`) passam a ter fundo sólido na cor de destaque do deck. Capa escura, slides de imagem, terminal/demo e Referências continuam como estavam (capa escura, o resto branco). A regra está no fim de `slides/tema-apresentacao.css` e vale só para slides que também têm uma classe `cor-<nome>`.

Texto nesses slides: o principal (número, citação, frase, frase de apoio do número) fica branco `#ffffff`. O secundário (linha de apoio, tradução, fonte da citação, `[n]` e número da página) usa o tom 10 do mesmo matiz no Carbon. Não precisou escurecer o fundo: o tom 60 do destaque já passa AA com branco, inclusive no laranja e no verde-água. Não há links nesses slides hoje; se entrar algum, fica branco com sublinhado no tom 10.

| Deck | Fundo de impacto (tom 60) | Texto principal | Contraste | Texto secundário e página (tom 10) | Contraste |
|---|---|---|---|---|---|
| 01 Agent skills em produção | roxo `#8a3ffc` | branco `#ffffff` | 5,0:1 | `#f6f2ff` | 4,5:1 |
| 02 Vercel, estado da IA | azul `#0f62fe` | branco `#ffffff` | 5,0:1 | `#edf5ff` | 4,5:1 |
| 03 Incidente na HashiCorp | vermelho `#da1e28` | branco `#ffffff` | 5,0:1 | `#fff1f1` | 4,5:1 |
| 04 Menos harness, mais modelo | verde-água `#007d79` | branco `#ffffff` | 5,0:1 | `#d9fbfb` | 4,5:1 |
| 08 Migração com ast-grep | verde `#198038` | branco `#ffffff` | 5,0:1 | `#defbe6` | 4,6:1 |
| 09 orjson, vulnerabilidades | magenta `#d02670` | branco `#ffffff` | 5,0:1 | `#fff0f7` | 4,6:1 |
| 10 P-256 | laranja `#ba4e00` | branco `#ffffff` | 5,0:1 | `#fff2e8` | 4,6:1 |

Valores exatos: branco sobre o fundo vai de 4,99:1 (verde-água) a 5,03:1 (laranja); o tom 10 vai de 4,54:1 (roxo) a 4,58:1 (laranja). O tom 20 do mesmo matiz ficaria em torno de 3,8:1 e não passa AA para texto pequeno, por isso o secundário usa o tom 10.

Deck 10: a tabela com as células vermelhas de alerta (P-256) fica no slide de demo, que continua branco.

## O que NÃO deve parecer
Template de IA: texto pequeno em caixa alta acima do título ("O GANCHO"), fileira de 3 ou 4 cards com número, listas de 3 bullets em todo slide, barra colorida lateral, moldura de navegador falsa, emojis, gradiente, fundo creme com destaque terracota ou tomate, mono em legenda pequena, metadados separados por ponto médio, rodapé de fonte em todo slide, títulos-rótulo ("Contexto", "Conclusão", "Checklist de segunda-feira").
