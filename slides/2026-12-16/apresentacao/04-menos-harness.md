---
marp: true
theme: radar-apresentacao
paginate: true
lang: pt-BR
title: "Menos harness, mais modelo"
---
<!-- _class: capa cor-verde-agua -->

# Menos harness, mais modelo

<p>Anthropic, Microsoft e Google DeepMind chegaram na mesma conclusão sobre agentes. Com ressalvas.</p>

<p class="autor">Mateus Bentes, Radar Tech, 16/12/2026, ~9 min</p>

<!-- FALA (25s): Essa pauta é sobre como a gente monta agente. Três times grandes publicaram quase juntos a mesma ideia: com modelo de ponta, boa parte do que a gente coloca em volta dele, regra, prompt gigante, tool específica, subagente obrigatório, atrapalha mais do que ajuda. Vou mostrar a evidência de cada um e depois ser bem crítico, porque todo mundo aqui vende modelo. -->

---

<!-- _class: cor-verde-agua -->
## Toda regra em volta do modelo tem um ponto certo, e ele muda a cada modelo

<figure><img src="img/04-menos-harness/anth-goldilocks.png" alt="Figura 1 do artigo da Anthropic"><figcaption>Anthropic [1]</figcaption></figure>

<!-- FALA (25s): Só pra alinhar o termo. Harness é tudo que a gente coloca em volta do modelo pra ele virar agente: o prompt com regras, as tools, a orquestração, tipo subagente e revisor, e os limites de token e tempo. A frase do paper da Microsoft resume a tese: pra modelo fraco isso é muleta, pra modelo de ponta vira jaula. Cada regra é uma decisão tomada antes do modelo ver a tarefa. -->

---
<!-- _class: numero cor-verde-agua -->

<div class="n">80%+</div>

<p>do system prompt do Claude Code foi removido sem perda mensurável nos evals de código</p>

<p class="apoio">Segundo a própria Anthropic [1]</p>

<!-- FALA (50s): O número que me chamou atenção: a Anthropic tirou mais de 80% do system prompt do Claude Code, incluindo muita regra fixa, e diz que não perdeu nada mensurável nos evals de código. Ou seja, o próprio produto deles está ficando mais magro. Guarda o "segundo a própria Anthropic", que eu volto nisso. Isso tá no artigo da Anthropic, do Lance Martin, publicado dia 8. O exemplo que eles dão é bom pra gente: o prompt antigo dizia "evite comentários por padrão". Isso é errado num código cheio de docstring. Trocaram por "siga a densidade de comentários, os nomes e o estilo do código ao redor". Ou seja, troca regra fixa por critério e deixa o modelo decidir olhando o contexto. -->

---

<!-- _class: cor-verde-agua -->
## Um revisor em cada chamada de tool: 89% mais caro, sem acerto a mais

<figure><img src="img/04-menos-harness/anth-revisor.png" alt="Figura 3 do artigo da Anthropic"><figcaption>Anthropic [1]</figcaption></figure>

<!-- FALA (40s): Os anti-padrões, cada um com o custo que eles mediram. Pedir pro modelo conferir de novo o pedido depois de todo reembolso: 23% mais caro, sem ganhar acerto. Um revisor checando cada chamada de tool: 89% mais caro, sem melhorar. Obrigar a delegar pra um subagente especialista, em vez de só deixar disponível: 55%. E o clássico "tenha cuidado extra em todo ticket": 11%. Tudo isso no benchmark de atendimento deles, que eles mesmos chamam de brinquedo. A ideia é: o modelo novo já faz isso sozinho, e a instrução vira trabalho duplicado. -->

---

<!-- _class: cor-verde-agua -->
## Freehand: um shell, memória própria e um medidor de custo

<figure><img src="img/04-menos-harness/freehand-diagrama.png" alt="Diagrama do harness Freehand"><figcaption>Microsoft Research, Freehand [2]</figcaption></figure>

<!-- FALA (30s): A segunda voz é um paper da Microsoft Research com universidades chinesas, o Freehand. O harness inteiro é: um prompt de umas 200 palavras que só descreve o ambiente, uma única tool de bash, o histórico da conversa como um arquivo que o próprio modelo edita, e um medidor de custo e tempo. Segundo o paper, ele ganhou do harness oficial de cada modelo, Codex, Claude Code e Gemini CLI, nas 11 configurações, por 5,1 pontos em média e com 45% menos custo. -->

---

<!-- _class: cor-verde-agua -->
## Com modelo fraco o harness ajuda. Com o de ponta, atrapalha

<figure><img src="img/04-menos-harness/freehand-muleta-jaula.png" alt="Gráficos do Freehand por nível de modelo"><figcaption>Freehand [2]</figcaption></figure>

<!-- FALA (25s): E esse é o resultado que a maioria dos resumos pula. Com os modelos mais fracos de cada família, o harness oficial ainda ganha, de 5 a 7 pontos. Com os modelos de ponta, inverte, e o Freehand ganha de 2,5 a 7,6. Então não é "harness é ruim". É: quanto mais forte o modelo, menos harness ele precisa. Se a gente usa modelo barato num workload, as regras podem continuar ajudando. -->

---

<!-- _class: cor-verde-agua -->
## No Google DeepMind: de 12,4 mil tokens de instrução para 574

<figure class="escuro"><img src="img/04-menos-harness/schmid-tokens.jpg" alt="Frame da palestra de Philipp Schmid"><figcaption>Philipp Schmid, AI Engineer, 6:10 [7]</figcaption></figure>

<!-- FALA (35s): A terceira voz é uma palestra do Philipp Schmid, do Google DeepMind, no AI Engineer. A cada seis meses ele refaz o agente de código do zero pra ver o que dá pra tirar. O agente de 16 tools de 2025 mandava 12 mil e 400 tokens de instrução e definição de tool em cada request; o de 2026, com uma tool só, manda 574. Numa tarefa real, com o Gemini 4 Carbon, as tools estruturadas fizeram 47 chamadas e só Bash fez 18, e as duas passaram. Os números estão nos capítulos da palestra, nos minutos 6:10 e 7:05. -->

---

<!-- _class: cor-verde-agua -->
## O baseline do paper está 9,3 pontos abaixo do número público

<figure><img src="img/04-menos-harness/issue-203.png" alt="Issue 203 do repositório do Freehand"><figcaption>GitHub, issue #203 [5]</figcaption></figure>

<!-- FALA (50s): Agora o lado crítico, e ele pesa. A própria Anthropic diz que os números de auditoria são ilustrativos, porque eles plantaram os anti-padrões no benchmark. O Freehand foi avaliado pelos próprios autores, e essa issue aberta no repo compara os baselines do paper com resultados públicos: no Claude Code com Opus 5.5, o paper dá 54,9%, e a referência pública da Anthropic dá 64,2%. Se o baseline estiver baixo, a vantagem do Freehand encolhe. O Schmid rodou cada tarefa uma vez só e só com Gemini, ele mesmo avisa que pode ser ruído. E os três vendem modelo e token, então "confie mais no modelo" é conveniente pra eles. A tese é plausível e bate com o que outros relatam, mas não está provada de forma independente. -->

---
<!-- _class: citacao cor-verde-agua -->

<blockquote><p>“We planted these patterns ourselves, so treat this as illustrative.”</p></blockquote>

<p class="trad">A gente mesmo plantou esses padrões, então trate como ilustrativo.</p>

<p class="quem">Anthropic, sobre o próprio benchmark de auditoria [1]</p>

<!-- FALA (20s): E vale ler essa frase do próprio artigo da Anthropic. Os números de auditoria vêm de padrões que eles mesmos plantaram num benchmark de brinquedo. Não é prova, é ilustração. A tese pode estar certa e mesmo assim cada time precisa medir no próprio caso. -->

---
<!-- _class: demo cor-verde-agua -->

## Dá pra auditar o nosso harness hoje

```bash
# 1. quanto "booster" a gente acumulou nas instruções dos agentes
grep -rnE "IMPORTANT|MUST|CRITICAL|NEVER" CLAUDE.md AGENTS.md .cursor/rules/

# 2. auditoria da própria Anthropic, dentro do Claude Code
claude update && claude
> /doctor prompt-audit          # CLAUDE.md e skills
> /claude-api harness-audit     # harness próprio na Claude Platform

# 3. rodar o mesmo eval antes e depois, comparar acerto e custo
```

<!-- FALA (35s): Como testar isso amanhã. Primeiro, um grep simples pra ver quanto IMPORTANT, MUST e NEVER a gente acumulou nas instruções. Segundo, a Anthropic publicou dois comandos de auditoria: o prompt-audit, que olha CLAUDE.md e skills, e o harness-audit, pra harness próprio. Eu não rodei aqui, estão descritos no artigo. E o terceiro passo é o que eles mesmos recomendam e é o mais importante: rodar o mesmo eval antes e depois e comparar acerto e custo. Sem eval, tirar regra é chute, igual colocar regra. -->

---
<!-- _class: frase cor-verde-agua -->

## A cada modelo novo, tenta tirar harness antes de colocar mais. E mede.

<!-- FALA (70s): Trazendo pra cá. A gente tem CLAUDE.md, AGENTS.md, regras do Cursor, que foram crescendo a cada vez que o agente errou. Muita regra ali foi escrita pra modelo de um ano atrás. Também tem tool repetida e subagente com papel fixo, que a Anthropic diz pra evitar. Mas tem um cuidado: o que não pode falhar não deve depender do texto. O Ajay Chavda registrou milhares de vezes em que modelos de ponta quebraram regra escrita em skill; o que segurou foi checagem por script. A própria Anthropic diz pra manter tool restrita quando ela impõe um limite. Três perguntas pra gente discutir. Quais regras das nossas instruções de agente ainda fazem sentido, e quem escreveu cada uma? A gente tem algum eval pra provar que tirar uma regra não piorou nada? E qual regra é tão importante que devia virar check na CI em vez de ficar no texto? Vale sair daqui com um dono pra essa auditoria. A frase pra levar: a cada modelo novo, a primeira tentativa é tirar harness, não colocar. E sempre com um eval pra provar. -->

---
<!-- _class: referencias cor-verde-agua -->

## Referências

1. [Anthropic (claude.dev): Unhobbling agent harnesses](https://claude.dev/blog/unhobbling-agent-harnesses/)
2. [Microsoft: Freehand, The Bitter Lesson Comes to Agent Harnesses](https://microsoft.github.io/FreeHand/)
3. [Paper do Freehand no arXiv](https://arxiv.org/html/2612.02442)
4. [Repositório microsoft/FreeHand](https://github.com/microsoft/FreeHand)
5. [GitHub: issue #203 sobre reprodutibilidade e baselines do Freehand](https://github.com/microsoft/FreeHand/issues/203)
6. [theforloops: Freehand review](https://theforloops.com/posts/freehand-agent-harness-review)
7. [AI Engineer: I deleted 90% of my harness, Philipp Schmid (Google DeepMind)](https://ai.engineer/talks/AnUH-wLTizU-i-deleted-90-my-harness-it-got)
8. [Vídeo da palestra no YouTube](https://youtu.be/AnUH-wLTizU)
9. [Ajay Chavda: Opus & Sonnet keep breaking written rules in skills](https://ajaychavda.com/blog/turn-off-superpowers-frontier-models)
10. [Post do @ClaudeDevs no X](https://x.com/ClaudeDevs/status/2130377920824877172)
11. [Post do @addyosmani no X](https://x.com/addyosmani/status/2130565205382009002)

<p class="nota">Deck publicado em matbentes.github.io/radar-semanal</p>

<!-- FALA (10s): As fontes com link. O deck fica publicado no site do radar. -->
