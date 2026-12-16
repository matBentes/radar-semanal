---
marp: true
theme: radar-apresentacao
paginate: true
footer: "Radar Tech · 16/12/2026 · Agent skills em produção"
title: "Apresentação: Agent skills em produção (Uber, Cloudflare e JetBrains)"
---

<!-- _class: capa -->
<!-- _paginate: false -->
<!-- _footer: "" -->

<p class="tag">Radar Tech · semana de 16/12/2026</p>

# Agent skills em produção

<p>Uber, Cloudflare e JetBrains: como testar uma skill antes de espalhar pro time</p>
<p>Apresentação completa · ~5 min</p>

<!--
FALA (20s): Essa pauta é sobre agent skills, aqueles pacotes de instrução que a gente dá pro agente fazer uma tarefa bem feita. Três empresas publicaram quase na mesma semana como usam isso de verdade. O recado principal: skill é código, então tem que ser testada antes de ir pro time todo.
-->

---

<!-- _class: numero -->

<p class="kicker">O gancho</p>

<span class="huge">1 → 5.000+</span>
<span class="desc">skills no marketplace interno da Uber, de outubro de 2025 a outubro de 2026</span>
<span class="sub">E mais de 1 milhão de invocações de skills em um único mês.</span>

<p class="fonte">Fonte: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering: How Uber Evals 1 Million Agent Skill Invocations a Month</a></p>

<!--
FALA (20s): Pra dar a escala: a Uber saiu de uma skill pra mais de cinco mil em um ano, e os agentes chamaram skills mais de um milhão de vezes num mês. Quando tem esse volume, a pergunta deixa de ser "como escrevo uma skill" e vira "como sei que ela ajuda".
-->

---

<p class="kicker">O próprio artigo</p>

## O post da Uber Engineering

<div class="print" style="width:760px"><div class="barra">uber.com/blog/optimizing-ubers-agent-skills</div><img src="img/01-agent-skills/uber-topo.png" class="topo" style="height:400px" alt="Print de uber.com/blog/optimizing-ubers-agent-skills"></div>

<p class="fonte">Fonte: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering: How Uber Evals 1 Million Agent Skill Invocations a Month</a> (23/11), repercutido pelo <a href="https://www.infoq.com/news/2026/12/uber-agent-skills/">InfoQ</a> em 09/12</p>

<!--
FALA (15s): Esse é o post original, do blog de engenharia da Uber, assinado por três engenheiros seniores. O InfoQ repercutiu na semana passada. Vou usar trechos dele como evidência nos próximos slides.
-->

---

<p class="kicker">O que é uma skill</p>

## Uma pasta com um Markdown que ensina um trabalho

<p class="quote">"A skill is a Markdown file that teaches an AI agent to do one job well, such as creating a pull request, querying a metrics store, or outlining a weekly sales presentation."</p>
<p class="trad">uma skill é um arquivo Markdown que ensina um agente a fazer bem um trabalho, como abrir um PR, consultar métricas ou montar uma apresentação semanal.</p>

<p class="fonte">Fonte: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering: How Uber Evals 1 Million Agent Skill Invocations a Month</a></p>

<!--
FALA (25s): A definição da própria Uber é bem pé no chão: um arquivo Markdown que ensina o agente a fazer um trabalho. Na prática é uma pasta com um SKILL.md, que tem nome, descrição e instruções, e pode ter scripts junto. O agente só carrega o corpo quando a tarefa pede. Ou seja, é conhecimento do time empacotado, tipo um runbook.
-->

---

<p class="kicker">Evidência 1 · Uber</p>

## Teste com e sem a skill, e um juiz cego

<p class="quote">"we replay real prompts once with the skill and once without, and a blind judge picks the better answer."</p>
<p class="trad">a gente repete prompts reais uma vez com a skill e uma vez sem, e um juiz cego escolhe a melhor resposta.</p>

<p class="fonte">Fonte: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering: How Uber Evals 1 Million Agent Skill Invocations a Month</a></p>

<!--
FALA (25s): O método da Uber é o que eu mais queria trazer. Eles pegam prompts reais, rodam uma vez com a skill e uma vez sem, e um juiz que não sabe qual é qual escolhe a melhor resposta. É um teste A/B simples. E tem um detalhe: eles também testam tirar palavras da skill, porque com modelo melhor, texto demais pode piorar o resultado.
-->

---

<p class="kicker">Evidência 1 · o resultado</p>

## Na skill de data warehouse, a diferença foi clara

<div class="print" style="width:900px"><div class="barra">uber.com/blog · ablation test</div><img src="img/01-agent-skills/uber-87.png" alt="Print de uber.com/blog · ablation test"></div>

<div class="nums c3">
<div class="n"><b>87%</b><span>das comparações ganhas pela resposta com a skill</span></div>
<div class="n warn"><b>6x</b><span>mais erros de tool nas sessões sem a skill</span></div>
<div class="n warn"><b>+31%</b><span>de tempo nas sessões sem a skill</span></div>
</div>

<p class="fonte">Fonte: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering: How Uber Evals 1 Million Agent Skill Invocations a Month</a></p>

<!--
FALA (30s): E o resultado, no print do próprio post. Na skill que roda consultas no data warehouse, sem a skill o agente fez 13% mais chamadas de tool, teve seis vezes mais erros e levou 31% mais tempo. A resposta com skill ganhou 87% das comparações. Importante: esse número é de uma skill só, não de todas. Eles mesmos dizem que na maioria dos casos ajudou, não em todos.
-->

---

<p class="kicker">Evidência 2 · Cloudflare</p>

## Skill de segurança testada em bugs reais

<div class="duo" style="grid-template-columns:0.62fr 1.38fr">
<div>
<div class="nums" style="margin-top:0;gap:22px">
<div class="n"><b>7 de 10</b><span>bugs reais achados às cegas, mais parte de um oitavo</span></div>
<div class="n"><b>~US$ 19</b><span>por repositório nesse teste (US$ 190 nos 10)</span></div>
</div>
<p class="small" style="margin-top:26px">As 2 falhas estavam em código de biblioteca de terceiros que ela não leu.</p>
</div>
<div class="print" style="width:700px"><div class="barra">blog.cloudflare.com/new-security-audit-skill</div><img src="img/01-agent-skills/cf-blind.png" alt="Print de blog.cloudflare.com/new-security-audit-skill"></div>
</div>

<p class="fonte">Fonte: <a href="https://blog.cloudflare.com/new-security-audit-skill/">Cloudflare Blog: Open-sourcing the new security-audit skill</a></p>

<!--
FALA (35s): A Cloudflare fez um teste parecido, mas com bugs reais. Pegaram dez bugs que já tinham sido achados e corrigidos, voltaram o código pra antes da correção e rodaram a skill sem nenhum ajuste pra esses casos. Achou sete, mais a parte crítica de um oitavo, e errou dois que estavam em biblioteca de terceiros. Custou uns 190 dólares nos dez repositórios. Detalhe honesto deles: chamam isso de "um harness fingindo ser skill", e o benchmark é deles mesmos.
-->

---

<p class="kicker">Evidência 3 · JetBrains</p>

## A skill define o que conta como prova

<div class="print" style="width:900px"><div class="barra">blog.jetbrains.com/go · goland-debugger</div><img src="img/01-agent-skills/jb-bar.png" alt="Print de blog.jetbrains.com/go · goland-debugger"></div>

<p class="trad" style="margin-left:0;margin-top:22px">Pra dizer que uma linha é executada, o agente precisa de um breakpoint atingido. Antes de editar, tem que achar a primeira mudança de estado errada.</p>

<p class="fonte">Fonte: <a href="https://blog.jetbrains.com/go/2026/12/09/goland-debugger-skill/">JetBrains: GoLand's Debugger Skill</a></p>

<!--
FALA (25s): O caso da JetBrains é diferente: a skill do debugger do GoLand não traz número, traz um padrão de evidência. O agente só pode afirmar que uma linha roda se bateu num breakpoint, e antes de mexer no código tem que mostrar a primeira mudança de estado errada, com valor e linha. É o tipo de regra que a gente cobraria de um dev júnior. Só que aqui não teve medição publicada.
-->

---

<p class="kicker">Contrapontos</p>

## Skill nem sempre ajuda, e não é de graça

<div class="nums c2" style="margin-top:12px">
<div class="n warn"><b>65,5% → 54,8%</b><span>issues resolvidas por um modelo forte com um pacote de skills (benchmark de 42 issues citado por Ajay Chavda)</span></div>
<div class="n warn"><b>US$ 0,75 → 2,19</b><span>custo mediano por issue no mesmo teste; só o modelo mais fraco melhorou</span></div>
</div>

<ul class="pts warn" style="margin-top:30px">
<li>Uber, Cloudflare e JetBrains medem <b>o próprio trabalho</b></li>
<li>Skill de terceiro é <b>dependência não auditada</b>: versão, dono e revisão</li>
</ul>

<p class="fonte">Fonte: <a href="https://ajaychavda.com/blog/turn-off-superpowers-frontier-models">Ajay Chavda: Opus &amp; Sonnet keep breaking written rules in skills</a> (não conferi o repositório do benchmark); <a href="https://www.infoq.com/news/2026/12/cloudsmith-ai-skill-registry/">InfoQ: Cloudsmith AI skill registry</a></p>

<!--
FALA (40s): Agora o lado crítico. Um benchmark pequeno, de 42 issues, citado pelo Ajay Chavda: com um pacote de skills bem popular, o modelo mais forte resolveu menos, de 65,5 pra 54,8%, e o custo por issue quase triplicou. Só o modelo fraco melhorou. Eu não conferi o repositório desse teste, então trato como sinal. E os três casos que eu mostrei são de empresas medindo o próprio trabalho. Por último, segurança: skill de terceiro roda com as permissões do agente. Tem que ter versão, dono e revisão, igual dependência. A Cloudsmith já está vendendo registro de skills justamente por isso.
-->

---

<p class="kicker">Na prática · segunda-feira</p>

## Como a gente testaria uma skill aqui

<ol class="check">
<li><span>Escolher 1 skill que o time já usa muito</span></li>
<li><span>Separar 20 a 30 pedidos reais do histórico</span></li>
<li><span>Rodar com e sem a skill, juiz cego compara<small>outro modelo ou um dev que não sabe qual é qual</small></span></li>
<li><span>Anotar custo e tempo por execução, além da vitória</span></li>
<li><span>Skill no repositório, com dono e review de PR</span></li>
</ol>

<p class="fonte">Fonte: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering: How Uber Evals 1 Million Agent Skill Invocations a Month</a>; adaptação nossa</p>

<!--
FALA (35s): Como isso vira prática aqui, sem ferramenta nova. Escolhe uma skill que a gente já usa bastante, tipo a de abrir PR no nosso padrão. Separa uns 20 a 30 pedidos reais. Roda cada um com e sem a skill e põe alguém, ou outro modelo, pra escolher às cegas. Anota também custo e tempo, porque skill que ganha mas custa o dobro talvez não compense. E a skill fica no repo com dono e revisão. Se não ganhar com folga, a gente simplifica ou apaga.
-->

---

<!-- _class: fecho -->

<p class="kicker">Pra levar</p>

## Skill é código: mede com e sem antes de distribuir, e trata como dependência.

<!--
FALA (15s): Resumindo numa frase: skill é código. Mede com e sem antes de espalhar, e trata como dependência, com dono e versão.
-->

---

<p class="kicker">Fontes</p>

## Fontes lidas

<ul class="fontes">
<li><a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering: How Uber Evals 1 Million Agent Skill Invocations a Month</a></li>
<li><a href="https://www.infoq.com/news/2026/12/uber-agent-skills/">InfoQ: How Uber Tests Whether Agent Skills Improve Results</a></li>
<li><a href="https://blog.cloudflare.com/new-security-audit-skill/">Cloudflare Blog: Open-sourcing the new security-audit skill</a></li>
<li><a href="https://github.com/cloudflare/security-audit-skill">Repositório cloudflare/security-audit-skill</a></li>
<li><a href="https://blog.jetbrains.com/go/2026/12/09/goland-debugger-skill/">JetBrains: GoLand's Debugger Skill</a></li>
<li><a href="https://ajaychavda.com/blog/turn-off-superpowers-frontier-models">Ajay Chavda: Opus &amp; Sonnet keep breaking written rules in skills</a></li>
<li><a href="https://www.infoq.com/news/2026/12/cloudsmith-ai-skill-registry/">InfoQ: Cloudsmith AI skill registry</a></li>
</ul>

<!--
FALA (10s): Todas as fontes com link, e o deck fica publicado no site do radar.
-->
