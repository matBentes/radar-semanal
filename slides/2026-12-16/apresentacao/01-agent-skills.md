---
marp: true
theme: radar-apresentacao
paginate: true
lang: pt-BR
title: "Agent skills em produção"
---
<!-- _class: capa cor-roxo -->

# Agent skills em produção

<p>Como Uber, Cloudflare e JetBrains testam uma skill antes de espalhar pro time</p>

<p class="autor">Mateus Bentes, Radar Tech, 16/12/2026, ~5 min</p>

<!-- FALA (20s): Essa pauta é sobre agent skills, aqueles pacotes de instrução que a gente dá pro agente fazer uma tarefa bem feita. Três empresas publicaram quase na mesma semana como usam isso de verdade. O recado principal: skill é código, então tem que ser testada antes de ir pro time todo. -->

---
<!-- _class: numero cor-roxo -->

<div class="n">5.000+</div>

<p>skills no marketplace interno da Uber, que tinha uma só em outubro de 2025</p>

<p class="apoio">Mais de 1 milhão de invocações num único mês [1]</p>

<!-- FALA (20s): Pra dar a escala: a Uber saiu de uma skill pra mais de cinco mil em um ano, e os agentes chamaram skills mais de um milhão de vezes num mês. Quando tem esse volume, a pergunta deixa de ser "como escrevo uma skill" e vira "como sei que ela ajuda". -->

---

<!-- _class: cor-roxo -->
## A Uber trata skill como produto: cria, roda, mede e melhora

<figure><img src="img/01-agent-skills/uber-mapa.png" alt="Mapa de agent skills da Uber"><figcaption>Uber Engineering [1]</figcaption></figure>

<!-- FALA (35s): Esse é o post original, do blog de engenharia da Uber, assinado por três engenheiros seniores. O InfoQ repercutiu na semana passada. Vou usar trechos dele como evidência nos próximos slides. A definição da própria Uber é bem pé no chão: um arquivo Markdown que ensina o agente a fazer um trabalho. Na prática é uma pasta com um SKILL.md, que tem nome, descrição e instruções, e pode ter scripts junto. O agente só carrega o corpo quando a tarefa pede. Ou seja, é conhecimento do time empacotado, tipo um runbook. -->

---

<!-- _class: cor-roxo -->
## Na maioria das skills, a resposta com skill ganha às cegas

<figure><img src="img/01-agent-skills/uber-ablation.png" alt="Gráfico de comparações cegas por skill da Uber"><figcaption>Uber Engineering [1]</figcaption></figure>

<!-- FALA (30s): O método da Uber é o que eu mais queria trazer. Eles pegam prompts reais, rodam uma vez com a skill e uma vez sem, e um juiz que não sabe qual é qual escolhe a melhor resposta. É um teste A/B simples. E tem um detalhe: eles também testam tirar palavras da skill, porque com modelo melhor, texto demais pode piorar o resultado. Cada barra desse gráfico é uma skill, e o que eles medem é quantas vezes a resposta com a skill ganhou do juiz cego. -->

---

<!-- _class: cor-roxo -->
## Na skill de data warehouse: 87% das vitórias

<figure><img src="img/01-agent-skills/uber-87.png" alt="Trecho do post da Uber sobre a skill de data warehouse"><figcaption>Uber Engineering [1]</figcaption></figure>

<!-- FALA (25s): E o resultado, no print do próprio post. Na skill que roda consultas no data warehouse, sem a skill o agente fez 13% mais chamadas de tool, teve seis vezes mais erros e levou 31% mais tempo. A resposta com skill ganhou 87% das comparações. Importante: esse número é de uma skill só, não de todas. Eles mesmos dizem que na maioria dos casos ajudou, não em todos. -->

---

<!-- _class: cor-roxo -->
## A Cloudflare achou 7 de 10 bugs reais, sem saber onde estavam

<figure><img src="img/01-agent-skills/cf-blind.png" alt="Trecho do post da Cloudflare sobre o teste cego"><figcaption>Cloudflare Blog [3]</figcaption></figure>

<!-- FALA (30s): A Cloudflare fez um teste parecido, mas com bugs reais. Pegaram dez bugs que já tinham sido achados e corrigidos, voltaram o código pra antes da correção e rodaram a skill sem nenhum ajuste pra esses casos. Achou sete, mais a parte crítica de um oitavo, e errou dois que estavam em biblioteca de terceiros. Custou uns 190 dólares nos dez repositórios. Detalhe honesto deles: chamam isso de "um harness fingindo ser skill", e o benchmark é deles mesmos. -->

---

<!-- _class: cor-roxo -->
## A JetBrains usa a skill pra definir o que conta como prova

<figure><img src="img/01-agent-skills/jb-bar.png" alt="Trecho do post da JetBrains sobre o debugger"><figcaption>JetBrains [5]</figcaption></figure>

<!-- FALA (25s): O caso da JetBrains é diferente: a skill do debugger do GoLand não traz número, traz um padrão de evidência. O agente só pode afirmar que uma linha roda se bateu num breakpoint, e antes de mexer no código tem que mostrar a primeira mudança de estado errada, com valor e linha. É o tipo de regra que a gente cobraria de um dev júnior. Só que aqui não teve medição publicada. -->

---

<!-- _class: cor-roxo -->
## Com modelo forte, um pacote de skills piorou o resultado

<figure><img src="img/01-agent-skills/ajay-benchmark.png" alt="Trecho do post do Ajay Chavda com o benchmark"><figcaption>Ajay Chavda [6], números do post, repositório não conferido</figcaption></figure>

<!-- FALA (40s): Agora o lado crítico. Um benchmark pequeno, de 42 issues, citado pelo Ajay Chavda: com um pacote de skills bem popular, o modelo mais forte resolveu menos, de 65,5 pra 54,8%, e o custo por issue quase triplicou. Só o modelo fraco melhorou. Eu não conferi o repositório desse teste, então trato como sinal. E os três casos que eu mostrei são de empresas medindo o próprio trabalho. Por último, segurança: skill de terceiro roda com as permissões do agente. Tem que ter versão, dono e revisão, igual dependência. A Cloudsmith já está vendendo registro de skills justamente por isso. -->

---
<!-- _class: frase cor-roxo -->

## Skill é código: mede com e sem antes de espalhar, e trata como dependência.

<!-- FALA (40s): Como isso vira prática aqui, sem ferramenta nova. Escolhe uma skill que a gente já usa bastante, tipo a de abrir PR no nosso padrão. Separa uns 20 a 30 pedidos reais. Roda cada um com e sem a skill e põe alguém, ou outro modelo, pra escolher às cegas. Anota também custo e tempo, porque skill que ganha mas custa o dobro talvez não compense. E a skill fica no repo com dono e revisão. Se não ganhar com folga, a gente simplifica ou apaga. Resumindo numa frase: skill é código. Mede com e sem antes de espalhar, e trata como dependência, com dono e versão. -->

---
<!-- _class: referencias cor-roxo -->

## Referências

1. [Uber Engineering: How Uber Evals 1 Million Agent Skill Invocations a Month](https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/)
2. [InfoQ: How Uber Tests Whether Agent Skills Improve Results](https://www.infoq.com/news/2026/12/uber-agent-skills/)
3. [Cloudflare Blog: Open-sourcing the new security-audit skill](https://blog.cloudflare.com/new-security-audit-skill/)
4. [Repositório cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill)
5. [JetBrains: GoLand's Debugger Skill](https://blog.jetbrains.com/go/2026/12/09/goland-debugger-skill/)
6. [Ajay Chavda: Opus & Sonnet keep breaking written rules in skills](https://ajaychavda.com/blog/turn-off-superpowers-frontier-models)
7. [InfoQ: Cloudsmith AI skill registry](https://www.infoq.com/news/2026/12/cloudsmith-ai-skill-registry/)

<p class="nota">Deck publicado em matbentes.github.io/radar-semanal</p>

<!-- FALA (10s): Todas as fontes com link, e o deck fica publicado no site do radar. -->
