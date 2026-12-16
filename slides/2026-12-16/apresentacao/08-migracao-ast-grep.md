---
marp: true
theme: radar-apresentacao
paginate: true
lang: pt-BR
title: "Uma regra no CI e uma skill descartável"
---
<!-- _class: capa cor-verde -->

# Uma regra no CI e uma skill descartável

<p>Como terminar uma migração com agentes sem deixar o código pela metade</p>

<p class="autor">Mateus Bentes, Radar Tech, 16/12/2026, ~6 min</p>

<!-- FALA (25s): Essa pauta é sobre um problema que todo mundo aqui já viu: migração que começa e nunca termina. O Justin Poehnelt, que já fez a migração de callbacks pra Promises no Google Maps, mostrou no AI Engineer Code Summit como terminou uma migração grande usando agentes. A receita é simples: uma regra de análise estática no CI e uma skill que você joga fora no final. -->

---
<!-- _class: numero cor-verde -->

<div class="n">264 de 345</div>

<p>chamadas que mapeavam erro jogavam fora a causa original, num código que compilava e passava nos testes</p>

<p class="apoio">Justin Poehnelt, AI Engineer Code Summit [1]</p>

<!-- FALA (25s): Depois de dois meses migrando pra Effect com agentes, o código dele compilava e passava em todos os testes. Só que, de 345 chamadas que mapeavam erro, 264 jogavam fora a causa original. E uma classe de erro genérica, a ServiceFailure, tava espalhada em 844 arquivos. Na prática: quando dava pau, ele via um null sem explicação. O teste verde não pegou nada disso. -->

---
<!-- _class: citacao cor-verde -->

<blockquote><p>“A half-migrated repository also teaches the next agent two ways to do everything.”</p></blockquote>

<p class="trad">Um repositório migrado pela metade também ensina o próximo agente dois jeitos de fazer tudo.</p>

<p class="quem">Justin Poehnelt [1]</p>

<!-- FALA (30s): E aqui é onde vira problema de todo mundo, não só de quem usa Effect. Repositório migrado pela metade ensina o próximo agente dois jeitos de fazer tudo. O agente olha o pacote do lado, vê o padrão velho e repete. Pensa em qualquer migração parada aqui: callback pra Promise, JavaScript pra TypeScript, troca de ORM. Com agente escrevendo código, o padrão velho volta mais rápido ainda. -->

---

<!-- _class: cor-verde -->
## Uso novo quebra o CI. O antigo vira lista de pendência

<figure class="borda-0"><img src="img/08-migracao-ast-grep/palestra-regras.jpg" alt="Slide da palestra sobre regras do ast-grep"><figcaption>slide da palestra, 5:58 [2]</figcaption></figure>

<!-- FALA (55s): Esse é o slide da palestra que resume tudo. Uma regra do ast-grep, que entende a árvore sintática do código, proíbe Date.now dentro de Effect.gen. Os arquivos que já violam vão pra lista de ignores. A partir daí, uso novo quebra o CI, e os antigos ficam listados até alguém corrigir. A lista de 27 arquivos zerou no mesmo dia; a de Promise.all, com 8 arquivos, levou 6 dias. A lista de exceções vira o backlog da migração. O fluxo é esse. Escreve a regra, joga quem já viola no ignores, e o CI passa a barrar uso novo no mesmo dia, sem esperar a migração acabar. Cada arquivo corrigido sai da lista. Quando a lista zera, você apaga a skill de migração. No repo dele, somando 31 listas, inclusive migrações que não eram de Effect, os arquivos ignorados caíram de 881 pra 61. -->

---
<!-- _class: demo cor-verde -->

## Rodei: o scan acusa só o código novo

<div class="lado codigo l23">

<pre><span class="t-dim"># rules/no-date-now-in-effect.yml</span>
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

<pre><span class="t-dim">$ ast-grep scan</span>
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

<p class="legenda">ast-grep 0.51.4 na box, 16/12/2026. Sintaxe de regras na documentação [3].</p>

<!-- FALA (30s): Pra não ficar só na teoria, eu rodei isso. É a mesma regra da palestra, com um sgconfig.yml apontando pra pasta rules. Criei dois arquivos: um novo com Date.now dentro do Effect.gen, e um legado que tá no ignores. O scan acusou só o arquivo novo, saiu com código 1, ou seja, quebraria o CI, e ignorou o legado e o Date.now que tá fora do Effect.gen. Isso roda em menos de um segundo e serve pra qualquer linguagem que o ast-grep suporta. -->

---

<!-- _class: cor-verde -->
## Só com regra, o agente termina, mas pega atalho

<figure class="borda-0"><img src="img/08-migracao-ast-grep/palestra-grafico.jpg" alt="Gráfico da palestra: regras forçaram os agentes a terminar"><figcaption>slide da palestra [2]</figcaption></figure>

<!-- FALA (40s): Ele mediu. Pegou código real, o plugin de SSO e de API key do Better Auth e a biblioteca jose, e rodou quatro configurações: nada, só skill, só regras, e as duas. Oito execuções cada, em VM isolada, mesmo prompt. Detalhe importante: todas as 32 execuções passaram no próprio check de tipos e testes. Ou seja, se você olhasse só o CI verde, ia achar que todas funcionaram. Nesse gráfico cada bolinha é uma execução. As vermelhas, só com regras, chegam no fim, mas lá em cima, com muito atalho por cem sites. As verdes, regra mais skill, terminam e ficam lá embaixo. -->

---
<!-- _class: vert cor-verde -->

## Regra mais skill: 8 de 8 terminadas, atalhos de 16,4 para 2,0

<figure class="escuro"><img src="img/08-migracao-ast-grep/tabela.png" alt="Tabela do benchmark da palestra"><figcaption>ai.engineer [1]</figcaption></figure>

<!-- FALA (30s): A leitura é essa. Só com regras, o agente termina, mas trapaceia: 16 atalhos por execução, coisa tipo orDie, ou um catch que transforma erro em lista vazia. Com regras mais a skill, continua terminando 8 de 8 e os atalhos caem pra 2. Só a skill, sem regra, terminou 5 de 8. E tem custo: o custo por execução terminada sobe de uns 10 pra uns 14 dólares. Então não é de graça, mas é mais barato que um mês de migração pela metade. -->

---
<!-- _class: citacao cor-verde -->

<blockquote><p>“Delete it in the pull request that removes the final exemption.”</p></blockquote>

<p class="trad">Apague a skill no pull request que remove a última exceção.</p>

<p class="quem">Justin Poehnelt, sobre a skill de migração [1]</p>

<!-- FALA (35s): A regra diz o que falta, mas não ensina como corrigir. Pra isso ele usa duas skills. A permanente descreve como o código novo deve ser. A descartável ensina a transição: o antes, o depois, um exemplo resolvido e os atalhos proibidos. Isso veio de um erro: três semanas depois de trocar Zod por Effect Schema, a skill permanente ainda falava de Zod. Separando, a limpeza fica fácil: apaga a skill no PR que remove a última exceção. A HumanLayer faz a mesma separação, de forma independente. -->

---
<!-- _class: numero cor-verde -->

<div class="n">1.200 → 16.000+</div>

<p>erros por dia em produção durante a limpeza, antes de cair pra menos de 300</p>

<p class="apoio">Parte era falha antes engolida aparecendo, segundo o autor [1]</p>

<!-- FALA (40s): Agora o lado crítico. O benchmark é do próprio autor, com duas ou três repetições, e os serviços sintéticos foram feitos por ele mesmo; ele diz isso no artigo. Os atalhos contados são só os que as regras escondidas conseguem reconhecer, então pode ter atalho que ninguém mediu. E em produção os erros diários pularam de uns 1.200 pra mais de 16 mil durante a limpeza. Ele acha que foi erro engolido aparecendo, e depois caiu pra menos de 300 por dia. Mas é bom saber: migração bem feita pode piorar o gráfico antes de melhorar. -->

---
<!-- _class: frase cor-verde -->

## A regra mede o que falta, a skill ensina como, e a gente protege a régua.

<!-- FALA (45s): O que dá pra fazer já. Um: escolhe uma migração parada aqui e um padrão antigo só. Dois: escreve a regra, joga quem já viola no ignores e liga no CI. Três: protege a régua com CODEOWNERS, porque agente que quer passar no check pode mexer na regra ou na lista. Quatro: escreve a skill descartável com exemplo, atalhos proibidos e as APIs públicas que não podem quebrar; nos testes dele, sem dizer isso, o agente quebrou interface pública em 5 de 8 execuções sintéticas. Resumindo: a regra mede o que falta, a skill ensina como fazer, e a gente protege a régua pra ninguém, nem o agente, afrouxar o check. Topa testar numa migração nossa? -->

---
<!-- _class: referencias cor-verde -->

## Referências

1. [ai.engineer: One Rule, One Throwaway Skill (artigo oficial, números do benchmark)](https://ai.engineer/talks/BLXKd0IUqM8)
2. [AI Engineer no YouTube: palestra do Justin Poehnelt (24 min)](https://youtu.be/BLXKd0IUqM8)
3. [ast-grep: Rule Essentials (sintaxe de regras)](https://ast-grep.github.io/guide/rule-config.html)
4. [InfoQ: Engineering Trust into AI-Led Modernization](https://www.infoq.com/articles/engineering-trust-ai-modernization/)
5. [Radar Tech: resumo da pauta 8](https://matbentes.github.io/radar-semanal/2026-12-16/08-migracao-ast-grep.html)

<!-- FALA (10s): As fontes estão aqui, e o deck tá publicado no link do radar. Perguntas? -->
