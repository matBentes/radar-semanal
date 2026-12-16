---
marp: true
theme: radar-apresentacao
paginate: true
footer: "Radar Tech · 16/12/2026 · Menos harness, mais modelo"
title: "Apresentação: Menos harness, mais modelo (Anthropic, Microsoft e Google DeepMind)"
---

<!-- _class: capa -->
<!-- _paginate: false -->
<!-- _footer: "" -->

<p class="tag">Radar Tech · semana de 16/12/2026</p>

# Menos harness, mais modelo

<p>Anthropic, Microsoft e Google DeepMind chegaram na mesma conclusão sobre agentes. Com ressalvas.</p>
<p>Apresentação completa · ~10 min</p>

<!--
FALA (25s): Essa pauta é sobre como a gente monta agente. Três times grandes publicaram quase juntos a mesma ideia: com modelo de ponta, boa parte do que a gente coloca em volta dele, regra, prompt gigante, tool específica, subagente obrigatório, atrapalha mais do que ajuda. Vou mostrar a evidência de cada um e depois ser bem crítico, porque todo mundo aqui vende modelo.
-->

---

<!-- _class: numero -->

<p class="kicker">O gancho</p>

<span class="huge">80%+</span>
<span class="desc">do system prompt do Claude Code foi removido, "sem perda mensurável" nos evals de código</span>
<span class="sub">Inclusive muitas regras fixas. Segundo a própria Anthropic, para modelos como Claude Opus 5 e Fable 5.</span>

<p class="fonte">Fonte: <a href="https://claude.dev/blog/unhobbling-agent-harnesses/">Anthropic (claude.dev): Unhobbling agent harnesses</a></p>

<!--
FALA (25s): O número que me chamou atenção: a Anthropic tirou mais de 80% do system prompt do Claude Code, incluindo muita regra fixa, e diz que não perdeu nada mensurável nos evals de código. Ou seja, o próprio produto deles está ficando mais magro. Guarda o "segundo a própria Anthropic", que eu volto nisso.
-->

---

<p class="kicker">Contexto</p>

## Harness é tudo que fica em volta do modelo

<div class="flow">
<div class="step"><b>Prompt</b>regras, passo a passo, "IMPORTANT"</div>
<div class="step"><b>Tools</b>uma por ação, ou um shell</div>
<div class="step"><b>Orquestração</b>subagentes, revisor, etapas fixas</div>
<div class="step"><b>Limites</b>tokens, timeout, compaction</div>
</div>

<p class="quote m" style="margin-top:40px">"For weaker models these presets are a crutch; for frontier models they become a cage."</p>
<p class="trad">para modelos mais fracos essas configurações prontas são muleta; para modelos de ponta viram jaula.</p>

<p class="fonte">Fonte: <a href="https://microsoft.github.io/FreeHand/">Microsoft: Freehand, The Bitter Lesson Comes to Agent Harnesses</a></p>

<!--
FALA (40s): Só pra alinhar o termo. Harness é tudo que a gente coloca em volta do modelo pra ele virar agente: o prompt com regras, as tools, a orquestração, tipo subagente e revisor, e os limites de token e tempo. A frase do paper da Microsoft resume a tese: pra modelo fraco isso é muleta, pra modelo de ponta vira jaula. Cada regra é uma decisão tomada antes do modelo ver a tarefa.
-->

---

<p class="kicker">Evidência · Anthropic</p>

## Estrutura que só aumenta o custo

<div class="nums c4">
<div class="n warn"><b>+23%</b><span>"confira de novo" depois de cada reembolso</span></div>
<div class="n warn"><b>+89%</b><span>revisor checando cada chamada de tool</span></div>
<div class="n warn"><b>+55%</b><span>delegação obrigatória a um especialista</span></div>
<div class="n warn"><b>+11%</b><span>"be extra careful on every ticket"</span></div>
</div>

<p class="small" style="margin-top:36px">Custo por ticket, sem ganho de acerto. Benchmark de atendimento de brinquedo, montado pela própria Anthropic.</p>

<p class="fonte">Fonte: <a href="https://claude.dev/blog/unhobbling-agent-harnesses/">Anthropic (claude.dev): Unhobbling agent harnesses</a></p>

<!--
FALA (45s): Os anti-padrões, cada um com o custo que eles mediram. Pedir pro modelo conferir de novo o pedido depois de todo reembolso: 23% mais caro, sem ganhar acerto. Um revisor checando cada chamada de tool: 89% mais caro, sem melhorar. Obrigar a delegar pra um subagente especialista, em vez de só deixar disponível: 55%. E o clássico "tenha cuidado extra em todo ticket": 11%. Tudo isso no benchmark de atendimento deles, que eles mesmos chamam de brinquedo. A ideia é: o modelo novo já faz isso sozinho, e a instrução vira trabalho duplicado.
-->

---

<p class="kicker">O próprio artigo · Anthropic</p>

## O próprio Claude Code ficou mais magro

<div class="print" style="width:900px"><div class="barra">claude.dev/blog · fixed process guidance</div><img src="img/04-menos-harness/anth-80.png" alt="Print de claude.dev/blog · fixed process guidance"></div>

<p class="trad" style="margin-left:0;margin-top:24px">Exemplo deles: a regra fixa "evite comentários" virou "siga a densidade de comentários, os nomes e o estilo do código ao redor".</p>

<p class="fonte">Fonte: <a href="https://claude.dev/blog/unhobbling-agent-harnesses/">Anthropic (claude.dev): Unhobbling agent harnesses</a></p>

<!--
FALA (35s): Esse é o artigo da Anthropic, do Lance Martin, publicado dia 8, no trecho do 80%. O exemplo que eles dão é bom pra gente: o prompt antigo dizia "evite comentários por padrão". Isso é errado num código cheio de docstring. Trocaram por "siga a densidade de comentários, os nomes e o estilo do código ao redor". Ou seja, troca regra fixa por critério e deixa o modelo decidir olhando o contexto.
-->

---

<p class="kicker">Evidência · Microsoft</p>

## Freehand: um shell, memória própria e um medidor

<div class="print" style="width:720px"><div class="barra">microsoft.github.io/FreeHand</div><img src="img/04-menos-harness/freehand-abstract.png" class="topo" style="height:400px" alt="Print de microsoft.github.io/FreeHand"></div>

<p class="fonte">Fonte: <a href="https://microsoft.github.io/FreeHand/">Microsoft: Freehand, The Bitter Lesson Comes to Agent Harnesses</a>; <a href="https://arxiv.org/html/2612.02442">paper no arXiv</a></p>

<!--
FALA (40s): A segunda voz é um paper da Microsoft Research com universidades chinesas, o Freehand. O harness inteiro é: um prompt de umas 200 palavras que só descreve o ambiente, uma única tool de bash, o histórico da conversa como um arquivo que o próprio modelo edita, e um medidor de custo e tempo. Segundo o paper, ele ganhou do harness oficial de cada modelo, Codex, Claude Code e Gemini CLI, nas 11 configurações, por 5,1 pontos em média e com 45% menos custo.
-->

---

<p class="kicker">Evidência · o detalhe que importa</p>

## Muleta para o modelo fraco, jaula para o forte

<div class="nums c2">
<div class="n warn"><b>+5,1 a 6,7 pts</b><span>para o harness oficial com os modelos mais fracos</span></div>
<div class="n"><b>+2,5 a 7,6 pts</b><span>para o Freehand com os modelos de ponta</span></div>
</div>

<div class="print" style="width:860px"><div class="barra">microsoft.github.io/FreeHand · crutch to cage</div><img src="img/04-menos-harness/freehand-medido.png" alt="Print de microsoft.github.io/FreeHand · crutch to cage"></div>

<p class="fonte">Fonte: <a href="https://microsoft.github.io/FreeHand/">Microsoft: Freehand, The Bitter Lesson Comes to Agent Harnesses</a> (Terminal-Bench 4, média de 5 rodadas)</p>

<!--
FALA (35s): E esse é o resultado que a maioria dos resumos pula. Com os modelos mais fracos de cada família, o harness oficial ainda ganha, de 5 a 7 pontos. Com os modelos de ponta, inverte, e o Freehand ganha de 2,5 a 7,6. Então não é "harness é ruim". É: quanto mais forte o modelo, menos harness ele precisa. Se a gente usa modelo barato num workload, as regras podem continuar ajudando.
-->

---

<p class="kicker">Evidência · Google DeepMind</p>

## "Apaguei 90% do meu harness"

<div class="nums c2">
<div class="n"><b>12,4k → 574</b><span>tokens de instrução e tools por request: agente de 16 tools em 2025 vs o de 1 tool em 2026</span></div>
<div class="n"><b>47 → 18</b><span>chamadas ao modelo na mesma tarefa: 8 tools estruturadas vs só Bash (Gemini 4 Carbon)</span></div>
</div>

<p class="small" style="margin-top:34px">Philipp Schmid refaz o agente de código a cada ~6 meses. Hoje: Bash, um visualizador de imagem e um prompt curto. Vídeo: <a href="https://youtu.be/AnUH-wLTizU?t=370">6:10</a> e <a href="https://youtu.be/AnUH-wLTizU?t=425">7:05</a>.</p>

<p class="fonte">Fonte: <a href="https://ai.engineer/talks/AnUH-wLTizU-i-deleted-90-my-harness-it-got">AI Engineer: I deleted 90% of my harness, Philipp Schmid (Google DeepMind)</a></p>

<!--
FALA (40s): A terceira voz é uma palestra do Philipp Schmid, do Google DeepMind, no AI Engineer. A cada seis meses ele refaz o agente de código do zero pra ver o que dá pra tirar. O agente de 16 tools de 2025 mandava 12 mil e 400 tokens de instrução e definição de tool em cada request; o de 2026, com uma tool só, manda 574. Numa tarefa real, com o Gemini 4 Carbon, as tools estruturadas fizeram 47 chamadas e só Bash fez 18, e as duas passaram. Os números estão nos capítulos da palestra, nos minutos 6:10 e 7:05.
-->

---

<p class="kicker">Contrapontos</p>

## Todo mundo aqui vende modelo

<ul class="pts warn">
<li>Anthropic: <b>benchmark de brinquedo</b>, os números da auditoria são "illustrative"</li>
<li>Freehand: avaliado <b>pelos próprios autores</b>; a issue #203 acha baseline abaixo da referência pública</li>
<li>Schmid: <b>1 execução</b> por tarefa, só modelos Gemini</li>
</ul>

<div class="print" style="width:940px"><div class="barra">github.com/microsoft/FreeHand/issues/203</div><img src="img/04-menos-harness/issue-203.png" alt="Print de github.com/microsoft/FreeHand/issues/203"></div>

<p class="fonte">Fonte: <a href="https://claude.dev/blog/unhobbling-agent-harnesses/">Anthropic (claude.dev): Unhobbling agent harnesses</a>; <a href="https://github.com/microsoft/FreeHand/issues/203">issue #203 no repo do Freehand</a>; <a href="https://theforloops.com/posts/freehand-agent-harness-review">theforloops: Freehand review</a>; <a href="https://ai.engineer/talks/AnUH-wLTizU-i-deleted-90-my-harness-it-got">AI Engineer: I deleted 90% of my harness, Philipp Schmid (Google DeepMind)</a></p>

<!--
FALA (50s): Agora o lado crítico, e ele pesa. A própria Anthropic diz que os números de auditoria são ilustrativos, porque eles plantaram os anti-padrões no benchmark. O Freehand foi avaliado pelos próprios autores, e essa issue aberta no repo compara os baselines do paper com resultados públicos: no Claude Code com Opus 5.5, o paper dá 54,9%, e a referência pública da Anthropic dá 64,2%. Se o baseline estiver baixo, a vantagem do Freehand encolhe. O Schmid rodou cada tarefa uma vez só e só com Gemini, ele mesmo avisa que pode ser ruído. E os três vendem modelo e token, então "confie mais no modelo" é conveniente pra eles. A tese é plausível e bate com o que outros relatam, mas não está provada de forma independente.
-->

---

<p class="kicker">Mundo real · o que muda pra nós</p>

## Nossos agentes acumulam regra de modelo velho

<ul class="pts">
<li><b>CLAUDE.md, AGENTS.md e regras do Cursor</b> cheios de MUST, NEVER e passo a passo</li>
<li>Tools que se sobrepõem e <b>subagentes que copiam o organograma</b></li>
<li>Mas <b>regra que não pode falhar vai pra CI</b>, não pro texto: teste, lint, permissão</li>
</ul>

<p class="fonte">Fonte: <a href="https://claude.dev/blog/unhobbling-agent-harnesses/">Anthropic (claude.dev): Unhobbling agent harnesses</a> (guia: "keep narrow tools that enforce a boundary"); <a href="https://ajaychavda.com/blog/turn-off-superpowers-frontier-models">Ajay Chavda: Opus &amp; Sonnet keep breaking written rules in skills</a></p>

<!--
FALA (40s): Trazendo pra cá. A gente tem CLAUDE.md, AGENTS.md, regras do Cursor, que foram crescendo a cada vez que o agente errou. Muita regra ali foi escrita pra modelo de um ano atrás. Também tem tool repetida e subagente com papel fixo, que a Anthropic diz pra evitar. Mas tem um cuidado: o que não pode falhar não deve depender do texto. O Ajay Chavda registrou milhares de vezes em que modelos de ponta quebraram regra escrita em skill; o que segurou foi checagem por script. A própria Anthropic diz pra manter tool restrita quando ela impõe um limite.
-->

---

<!-- _class: demo -->

<p class="kicker">Na prática · demo</p>

## Auditar hoje, medir antes e depois

```bash
# 1. quanto "booster" a gente acumulou nas instruções dos agentes
grep -rnE "IMPORTANT|MUST|CRITICAL|NEVER" CLAUDE.md AGENTS.md .cursor/rules/

# 2. auditoria da própria Anthropic, dentro do Claude Code
claude update && claude
> /doctor prompt-audit          # CLAUDE.md e skills
> /claude-api harness-audit     # harness próprio na Claude Platform

# 3. rodar o mesmo eval antes e depois, comparar acerto e custo
```

<p class="small">Comandos dos passos 2 e 3 descritos no artigo da Anthropic; não rodei aqui.</p>

<p class="fonte">Fonte: <a href="https://claude.dev/blog/unhobbling-agent-harnesses/">Anthropic (claude.dev): Unhobbling agent harnesses</a></p>

<!--
FALA (40s): Como testar isso amanhã. Primeiro, um grep simples pra ver quanto IMPORTANT, MUST e NEVER a gente acumulou nas instruções. Segundo, a Anthropic publicou dois comandos de auditoria: o prompt-audit, que olha CLAUDE.md e skills, e o harness-audit, pra harness próprio. Eu não rodei aqui, estão descritos no artigo. E o terceiro passo é o que eles mesmos recomendam e é o mais importante: rodar o mesmo eval antes e depois e comparar acerto e custo. Sem eval, tirar regra é chute, igual colocar regra.
-->

---

<p class="kicker">Pra discutir</p>

## Perguntas pra sala

<ul class="pts">
<li>Quais regras do nosso <b>CLAUDE.md e AGENTS.md</b> ainda fazem sentido?</li>
<li>A gente tem <b>eval</b> pra provar que tirar regra não piorou?</li>
<li>Que regra deveria virar <b>check na CI</b> em vez de texto?</li>
</ul>

<!--
FALA (90s): Três perguntas pra gente discutir. Quais regras das nossas instruções de agente ainda fazem sentido, e quem escreveu cada uma? A gente tem algum eval pra provar que tirar uma regra não piorou nada? E qual regra é tão importante que devia virar check na CI em vez de ficar no texto? Vale sair daqui com um dono pra essa auditoria.
-->

---

<!-- _class: fecho -->

<p class="kicker">Pra levar</p>

## A cada modelo novo, tente tirar harness antes de colocar mais. E meça.

<!--
FALA (15s): A frase pra levar: a cada modelo novo, a primeira tentativa é tirar harness, não colocar. E sempre com um eval pra provar.
-->

---

<p class="kicker">Fontes</p>

## Fontes lidas

<ul class="fontes">
<li><a href="https://claude.dev/blog/unhobbling-agent-harnesses/">Anthropic (claude.dev): Unhobbling agent harnesses</a></li>
<li><a href="https://microsoft.github.io/FreeHand/">Microsoft: Freehand, The Bitter Lesson Comes to Agent Harnesses</a>, <a href="https://github.com/microsoft/FreeHand">repositório</a> e <a href="https://arxiv.org/html/2612.02442">paper no arXiv</a></li>
<li><a href="https://github.com/microsoft/FreeHand/issues/203">GitHub: issue #203 sobre reprodutibilidade e baselines do Freehand</a></li>
<li><a href="https://theforloops.com/posts/freehand-agent-harness-review">theforloops: Freehand review</a></li>
<li><a href="https://ai.engineer/talks/AnUH-wLTizU-i-deleted-90-my-harness-it-got">AI Engineer: I deleted 90% of my harness, Philipp Schmid (Google DeepMind)</a> · <a href="https://youtu.be/AnUH-wLTizU">vídeo</a></li>
<li><a href="https://ajaychavda.com/blog/turn-off-superpowers-frontier-models">Ajay Chavda: Opus &amp; Sonnet keep breaking written rules in skills</a></li>
<li><a href="https://x.com/ClaudeDevs/status/2130377920824877172">Post do @ClaudeDevs no X</a> e <a href="https://x.com/addyosmani/status/2130565205382009002">post do @addyosmani</a></li>
</ul>

<!--
FALA (10s): As fontes com link. O deck fica publicado no site do radar.
-->
