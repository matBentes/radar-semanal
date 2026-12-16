---
marp: true
theme: radar-apresentacao
paginate: true
footer: "Radar Tech · semana de 16/12/2026 · Migração com agentes"
title: "Apresentação: Migração com agentes, uma regra no CI e uma skill descartável"
style: |
  section.centro { place-content: center stretch !important; }
  section.frase { place-content: center start !important; padding-left: 110px; padding-right: 140px; }
  section.frase h2 { font-size: 1.75em; line-height: 1.2; }
  blockquote { border-left: 6px solid var(--accent); margin: 26px 0 0; padding: 4px 0 4px 30px; font-size: 1.12em; line-height: 1.38; color: var(--ink); }
  blockquote p { margin: 0; }
  blockquote .pt { display: block; font-size: 0.6em; color: var(--muted); margin-top: 16px; line-height: 1.4; }
  .shot { display: block; margin: 14px auto 0; max-width: 100%; max-height: 440px; border-radius: 12px; border: 1px solid #e3e5ea; box-shadow: 0 10px 34px rgba(15, 20, 32, 0.13); }
  .shot.dark { border-color: #2a2f3a; }
  .cap { text-align: center; font-size: 0.55em; color: var(--muted); margin-top: 12px; }
  .lead { font-size: 0.95em; color: var(--muted); margin-top: 6px; }
  .huge { display: block; font-size: 4.4em; font-weight: 800; letter-spacing: -0.04em; color: var(--accent); line-height: 1; }
  .huge.warn { color: var(--warn); }
  ul.limpo { list-style: none; padding: 0; margin-top: 22px; }
  ul.limpo li { font-size: 1.02em; margin: 0 0 20px; padding-left: 34px; position: relative; line-height: 1.35; }
  ul.limpo li::before { content: ''; position: absolute; left: 0; top: 0.5em; width: 14px; height: 14px; border-radius: 4px; background: var(--accent); }
  ul.limpo.warn li::before { background: var(--warn); }
  ol.passos { padding-left: 1.2em; margin-top: 20px; }
  ol.passos li { font-size: 0.98em; margin: 0 0 16px; padding-left: 8px; }
  ol.passos li::marker { color: var(--accent); font-weight: 800; }
  pre.term { font-size: 0.48em; line-height: 1.5; margin: 0; }
  .t-ok { color: #6ee7b7; } .t-bad { color: #fca5a5; } .t-dim { color: #7f8aa0; } .t-hl { color: #fde68a; }
  .fontes li { font-size: 0.86em; margin: 0 0 14px; }
---

<!-- _class: capa -->
<!-- _paginate: false -->
<!-- _footer: "" -->

<p class="tag">Radar Tech · semana de 16/12/2026</p>

# Uma regra no CI e uma skill descartável

<p>Como terminar uma migração com agentes sem deixar o código pela metade</p>
<p>Baseado na palestra do Justin Poehnelt no AI Engineer Code Summit · ~6 min</p>

<!--
FALA (20s): Essa pauta é sobre um problema que todo mundo aqui já viu: migração que começa e nunca termina. O Justin Poehnelt, que já fez a migração de callbacks pra Promises no Google Maps, mostrou no AI Engineer Code Summit como terminou uma migração grande usando agentes. A receita é simples: uma regra de análise estática no CI e uma skill que você joga fora no final.
-->

---

<!-- _class: centro -->

<p class="kicker">O problema</p>

## Compilou. Passou nos testes. Tava errado.

<div class="grid c2" style="margin-top:30px">
<div><span class="huge warn" style="font-size:3.6em; white-space:nowrap">264 / 345</span><span class="lbl" style="font-size:0.7em">chamadas de tratamento de erro jogavam fora a causa original</span></div>
<div><span class="huge warn" style="font-size:3.6em">844</span><span class="lbl" style="font-size:0.7em">arquivos usando a mesma classe genérica de erro</span></div>
</div>

<p class="fonte">Fonte: <a href="https://ai.engineer/talks/BLXKd0IUqM8">ai.engineer, artigo oficial da palestra</a> · monorepo de 348 mil linhas em TypeScript e Svelte</p>

<!--
FALA (35s): Depois de dois meses migrando pra Effect com agentes, o código dele compilava e passava em todos os testes. Só que, de 345 chamadas que mapeavam erro, 264 jogavam fora a causa original. E uma classe de erro genérica, a ServiceFailure, tava espalhada em 844 arquivos. Na prática: quando dava pau, ele via um null sem explicação. O teste verde não pegou nada disso.
-->

---

<!-- _class: centro -->

<p class="kicker">Por que isso acontece em qualquer empresa</p>

## Repo meio migrado ensina o jeito errado

> A half-migrated repository also teaches the next agent two ways to do everything.
> <span class="pt">"Um repositório migrado pela metade ensina ao próximo agente dois jeitos de fazer tudo."</span>

<ul class="limpo" style="margin-top:34px">
<li>O agente copia o exemplo do pacote vizinho, novo ou velho</li>
<li>Callback pra Promise, JS pra TS, ORM antigo pra novo: mesma história</li>
</ul>

<p class="fonte">Fonte: <a href="https://ai.engineer/talks/BLXKd0IUqM8">ai.engineer, "One Rule, One Throwaway Skill"</a></p>

<!--
FALA (30s): E aqui é onde vira problema de todo mundo, não só de quem usa Effect. Repositório migrado pela metade ensina o próximo agente dois jeitos de fazer tudo. O agente olha o pacote do lado, vê o padrão velho e repete. Pensa em qualquer migração parada aqui: callback pra Promise, JavaScript pra TypeScript, troca de ORM. Com agente escrevendo código, o padrão velho volta mais rápido ainda.
-->

---

<p class="kicker">A ideia, no slide da própria palestra</p>

## Uma regra por padrão antigo

<img class="shot dark" src="img/08-migracao-ast-grep/palestra-regras.jpg" style="max-height:440px">

<p class="cap">"New matches fail CI. Old ones are listed until someone fixes them." · slide da palestra em <a href="https://youtu.be/BLXKd0IUqM8?t=358">5:58</a></p>

<p class="fonte">Fonte: <a href="https://youtu.be/BLXKd0IUqM8?t=358">AI Engineer no YouTube, Justin Poehnelt (5:58)</a></p>

<!--
FALA (40s): Esse é o slide da palestra que resume tudo. Uma regra do ast-grep, que entende a árvore sintática do código, proíbe Date.now dentro de Effect.gen. Os arquivos que já violam vão pra lista de ignores. A partir daí, uso novo quebra o CI, e os antigos ficam listados até alguém corrigir. A lista de 27 arquivos zerou no mesmo dia; a de Promise.all, com 8 arquivos, levou 6 dias. A lista de exceções vira o backlog da migração.
-->

---

<!-- _class: centro -->
<style scoped>.flow .step { font-size: 0.78em; padding: 18px 18px; }</style>

<p class="kicker">O fluxo</p>

## A lista de exceções vira o backlog

<div class="flow" style="margin-top:40px">
<div class="step"><b>1</b>Escreve a regra que barra o padrão antigo</div>
<div class="arrow">→</div>
<div class="step"><b>2</b>Quem já viola entra no <code>ignores</code></div>
<div class="arrow">→</div>
<div class="step"><b>3</b>CI barra qualquer uso novo</div>
<div class="arrow">→</div>
<div class="step"><b>4</b>Corrigiu o arquivo, sai da lista</div>
<div class="arrow">→</div>
<div class="step hl"><b>5</b>Lista vazia: apaga a skill</div>
</div>

<p style="margin-top:44px">No repo dele, somando 31 listas: <strong>881 → 61</strong> arquivos ignorados.</p>

<p class="fonte">Fonte: <a href="https://ai.engineer/talks/BLXKd0IUqM8">ai.engineer, capítulos da palestra</a></p>

<!--
FALA (30s): O fluxo é esse. Escreve a regra, joga quem já viola no ignores, e o CI passa a barrar uso novo no mesmo dia, sem esperar a migração acabar. Cada arquivo corrigido sai da lista. Quando a lista zera, você apaga a skill de migração. No repo dele, somando 31 listas, inclusive migrações que não eram de Effect, os arquivos ignorados caíram de 881 pra 61.
-->

---

<style scoped>pre.term { font-size: 0.56em; }</style>

<p class="kicker">Demo · rodei na box com ast-grep 0.51.4</p>

## Regra + saída real do scan

<div class="grid c2" style="grid-template-columns: 1fr 1.15fr; align-items:start; margin-top:10px">
<pre class="term"><span class="t-dim"># rules/no-date-now-in-effect.yml</span>
id: no-date-now-in-effect
language: TypeScript
severity: error
message: Use Clock instead of Date.now().
rule:
  pattern: Date.now()
  inside:
    pattern: Effect.gen($$$)
    stopBy: end
ignores:
  - src/legado.ts   <span class="t-dim"># backlog</span></pre>
<pre class="term"><span class="t-dim">$ ast-grep scan</span>
<span class="t-bad">error[no-date-now-in-effect]</span>: Use Clock instead of Date.now().
  ┌─ src/novo.ts:4:13
3 │   export const agora = Effect.gen(function* () {
4 │     const t = <span class="t-hl">Date.now()</span>
5 │     return t
6 │   })
<span> </span>
<span class="t-bad">Error: 1 error(s) found in code.</span>
<span class="t-dim">exit=1  → o CI quebra</span></pre>
</div>

<p class="small" style="margin-top:18px">Não acusou o <code>src/legado.ts</code> (está no ignores) nem o <code>Date.now()</code> fora do <code>Effect.gen</code>.</p>

<p class="fonte">Regra adaptada do <a href="https://ai.engineer/talks/BLXKd0IUqM8">artigo da palestra</a> · sintaxe: <a href="https://ast-grep.github.io/guide/rule-config.html">ast-grep, Rule Essentials</a></p>

<!--
FALA (40s): Pra não ficar só na teoria, eu rodei isso. É a mesma regra da palestra, com um sgconfig.yml apontando pra pasta rules. Criei dois arquivos: um novo com Date.now dentro do Effect.gen, e um legado que tá no ignores. O scan acusou só o arquivo novo, saiu com código 1, ou seja, quebraria o CI, e ignorou o legado e o Date.now que tá fora do Effect.gen. Isso roda em menos de um segundo e serve pra qualquer linguagem que o ast-grep suporta.
-->

---

<!-- _class: centro -->

<p class="kicker">A segunda metade da receita</p>

## Duas skills, com prazo de validade diferente

<div class="grid c2" style="margin-top:26px">
<div class="card" style="font-size:0.82em"><h4>Permanente</h4>Como o código novo deve ser. Serviços, erros, convenções. Serve pra quem começa um módulo hoje.</div>
<div class="card soft" style="font-size:0.82em"><h4>Descartável</h4>Do padrão velho pro novo, passo a passo. Exemplo resolvido, atalhos proibidos, quando parar.</div>
</div>

> Delete it in the pull request that removes the final exemption.
> <span class="pt">"Apague a skill no PR que remove a última exceção."</span>

<p class="fonte">Fonte: <a href="https://ai.engineer/talks/BLXKd0IUqM8">ai.engineer, "Keep the convention. Throw away the migration instructions."</a></p>

<!--
FALA (35s): A regra diz o que falta, mas não ensina como corrigir. Pra isso ele usa duas skills. A permanente descreve como o código novo deve ser. A descartável ensina a transição: o antes, o depois, um exemplo resolvido e os atalhos proibidos. Isso veio de um erro: três semanas depois de trocar Zod por Effect Schema, a skill permanente ainda falava de Zod. Separando, a limpeza fica fácil: apaga a skill no PR que remove a última exceção. A HumanLayer faz a mesma separação, de forma independente.
-->

---

<p class="kicker">Evidência · tabela do artigo</p>

## O benchmark em código real

<img class="shot dark" src="img/08-migracao-ast-grep/tabela.png" style="max-height:450px">

<p class="cap">Opus em Better Auth e jose · 8 execuções por configuração · todas passaram no próprio check</p>

<p class="fonte">Fonte: <a href="https://ai.engineer/talks/BLXKd0IUqM8">ai.engineer, "What finished across 212 benchmark migrations?"</a></p>

<!--
FALA (35s): Ele mediu. Pegou código real, o plugin de SSO e de API key do Better Auth e a biblioteca jose, e rodou quatro configurações: nada, só skill, só regras, e as duas. Oito execuções cada, em VM isolada, mesmo prompt. Detalhe importante: todas as 32 execuções passaram no próprio check de tipos e testes. Ou seja, se você olhasse só o CI verde, ia achar que todas funcionaram.
-->

---

<!-- _class: centro -->

<style scoped>.card { font-size: 0.8em; }</style>

<p class="kicker">Como ler a tabela</p>

## Regra força terminar. Skill tira o atalho.

<div class="grid c3" style="margin-top:30px">
<div class="card warn"><span class="big warn">16,4</span><span class="lbl">atalhos por execução só com regras, mesmo terminando 8 de 8</span></div>
<div class="card soft"><span class="big">2,0</span><span class="lbl">atalhos com regras + skill, também 8 de 8</span></div>
<div class="card"><span class="big" style="font-size:2em">US$ 10 → 14</span><span class="lbl">custo por execução terminada (US$ 10,35 e 14,25): qualidade custa token</span></div>
</div>

<p class="fonte">Fonte: <a href="https://ai.engineer/talks/BLXKd0IUqM8">ai.engineer, artigo oficial da palestra</a></p>

<!--
FALA (40s): A leitura é essa. Só com regras, o agente termina, mas trapaceia: 16 atalhos por execução, coisa tipo orDie, ou um catch que transforma erro em lista vazia. Com regras mais a skill, continua terminando 8 de 8 e os atalhos caem pra 2. Só a skill, sem regra, terminou 5 de 8. E tem custo: o custo por execução terminada sobe de uns 10 pra uns 14 dólares. Então não é de graça, mas é mais barato que um mês de migração pela metade.
-->

---

<!-- _class: centro -->

<p class="kicker">Contraponto</p>

## O que eu não compraria de olho fechado

<ul class="limpo warn">
<li>Benchmark do próprio autor: 2 a 3 repetições por alvo, e os serviços sintéticos foram feitos por ele</li>
<li>Só conta os atalhos que as regras escondidas reconhecem</li>
<li>Em produção, erros diários foram de ~1.200 pra mais de 16.000 durante a limpeza</li>
</ul>

<p class="small" style="margin-top:12px">As duas primeiras ressalvas estão no próprio artigo. O pico de erros, segundo o autor, foi em parte falha antes engolida aparecendo; caiu pra menos de 300/dia em outubro.</p>

<p class="fonte">Fonte: <a href="https://ai.engineer/talks/BLXKd0IUqM8">ai.engineer, ressalvas e capítulo "Errors spiked during cleanup"</a> · <a href="https://youtu.be/BLXKd0IUqM8?t=597">gráfico na palestra (9:57)</a></p>

<!--
FALA (35s): Agora o lado crítico. O benchmark é do próprio autor, com duas ou três repetições, e os serviços sintéticos foram feitos por ele mesmo; ele diz isso no artigo. Os atalhos contados são só os que as regras escondidas conseguem reconhecer, então pode ter atalho que ninguém mediu. E em produção os erros diários pularam de uns 1.200 pra mais de 16 mil durante a limpeza. Ele acha que foi erro engolido aparecendo, e depois caiu pra menos de 300 por dia. Mas é bom saber: migração bem feita pode piorar o gráfico antes de melhorar.
-->

---

<!-- _class: centro -->

<p class="kicker">O que dá pra fazer segunda-feira</p>

## Checklist pra uma migração parada

<ol class="passos">
<li>Escolha <strong>um</strong> padrão antigo e escreva uma regra ast-grep pra ele</li>
<li>Coloque quem já viola no <code>ignores</code> e rode no CI hoje</li>
<li>Proteja a régua: <code>rules/</code> e <code>sgconfig.yml</code> no <code>CODEOWNERS</code></li>
<li>Skill descartável: exemplo resolvido, atalhos proibidos, APIs públicas a preservar</li>
</ol>

<p class="fonte">Fonte: <a href="https://ai.engineer/talks/BLXKd0IUqM8">ai.engineer, "Your migration checklist"</a></p>

<!--
FALA (35s): O que dá pra fazer já. Um: escolhe uma migração parada aqui e um padrão antigo só. Dois: escreve a regra, joga quem já viola no ignores e liga no CI. Três: protege a régua com CODEOWNERS, porque agente que quer passar no check pode mexer na regra ou na lista. Quatro: escreve a skill descartável com exemplo, atalhos proibidos e as APIs públicas que não podem quebrar; nos testes dele, sem dizer isso, o agente quebrou interface pública em 5 de 8 execuções sintéticas.
-->

---

<!-- _class: frase -->
<!-- _paginate: false -->

<p class="kicker">Em uma frase</p>

## A regra mede o que falta, a skill ensina como, e o humano protege a régua.

<!--
FALA (15s): Resumindo: a regra mede o que falta, a skill ensina como fazer, e a gente protege a régua pra ninguém, nem o agente, afrouxar o check. Topa testar numa migração nossa?
-->

---

<p class="kicker">Fontes</p>

## Pra ler depois

<ul class="fontes">
<li><a href="https://ai.engineer/talks/BLXKd0IUqM8">ai.engineer: One Rule, One Throwaway Skill (artigo oficial, números do benchmark)</a></li>
<li><a href="https://youtu.be/BLXKd0IUqM8">AI Engineer no YouTube: palestra do Justin Poehnelt (24 min)</a></li>
<li><a href="https://ast-grep.github.io/guide/rule-config.html">ast-grep: Rule Essentials (sintaxe de regras)</a></li>
<li><a href="https://www.infoq.com/articles/engineering-trust-ai-modernization/">InfoQ: Engineering Trust into AI-Led Modernization (mesmas práticas, fonte independente)</a></li>
<li><a href="https://matbentes.github.io/radar-semanal/2026-12-16/08-migracao-ast-grep.html">Radar Tech: resumo da pauta 8</a></li>
</ul>

<p class="small" style="margin-top:20px">Demo rodada em 16/12/2026 com ast-grep 0.51.4. Números do benchmark e de produção: artigo oficial, não conferidos um a um no vídeo.</p>

<!--
FALA (10s): As fontes estão aqui, e o deck tá publicado no link do radar. Perguntas?
-->
