---
marp: true
theme: radar-apresentacao
paginate: true
footer: "Radar Tech · 16/12/2026 · Estado da IA em produção (Vercel)"
title: "Apresentação: O estado da IA em produção em 2026 (Vercel AI Gateway)"
---

<!-- _class: capa -->
<!-- _paginate: false -->
<!-- _footer: "" -->

<p class="tag">Radar Tech · semana de 16/12/2026</p>

# O estado da IA em produção em 2026

<p>O que um ano de tráfego pago no AI Gateway da Vercel mostra sobre modelo, custo e agentes</p>
<p>Apresentação completa · ~10 min</p>

<!--
FALA (25s): Essa pauta é sobre dinheiro e escolha de modelo. A Vercel publicou um relatório com um ano de tráfego pago do AI Gateway dela, que é um proxy por onde muita empresa chama LLM. Dá pra ver quem está gastando onde, quanto dos tokens já vai pra modelo aberto e o peso dos agentes. Vou mostrar os números com o print do relatório e no fim o que eu acho que muda pra gente, com as ressalvas.
-->

---

<!-- _class: numero -->

<p class="kicker">O gancho</p>

<span class="huge">7% → 62%</span>
<span class="desc">dos tokens no AI Gateway foram para modelos open-weight em 11 meses</span>
<span class="sub">De dezembro de 2025 a novembro de 2026. O pico passou de três quartos em setembro.</span>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a></p>

<!--
FALA (25s): O número que abre o relatório: em dezembro do ano passado, 7% dos tokens iam pra modelo de pesos abertos. Em novembro, 62%. Chegou a passar de três quartos em setembro. Ou seja, em volume, modelo aberto já é maioria. Mas segura esse número, porque volume não é dinheiro, e isso vai aparecer daqui a pouco.
-->

---

<p class="kicker">O próprio artigo</p>

## O relatório anual do AI Gateway

<div class="print" style="width:620px"><div class="barra">vercel.com/blog/the-state-of-production-ai-in-2026</div><img src="img/02-vercel-estado-ia/vercel-topo.png" class="topo" style="height:420px" alt="Print de vercel.com/blog/the-state-of-production-ai-in-2026"></div>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a>, 9/12/2026</p>

<!--
FALA (15s): Esse é o relatório, publicado dia 9 no blog da Vercel. Base: tráfego anônimo e agregado de times pagantes do AI Gateway, de dezembro de 2025 a novembro de 2026.
-->

---

<p class="kicker">Os achados, no texto deles</p>

## Seis conclusões em uma lista

<div class="print" style="width:580px"><div class="barra">vercel.com/blog · key findings</div><img src="img/02-vercel-estado-ia/bullets.png" alt="Print de vercel.com/blog · key findings"></div>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a></p>

<!--
FALA (35s): Esse é o resumo que eles mesmos fazem, e eu marquei dois pontos. Um: o open-weight foi de 7 pra 62% dos tokens. Dois: pela estimativa deles, agentes foram quase nove de cada dez dólares gastos em novembro. Os outros: a Anthropic segue liderando o gasto, mas a vantagem caiu pela metade; Z.ai e Moonshot saíram de menos de 2% pra 25% do gasto; e quase nove em cada dez times novos começam com Anthropic, Google ou OpenAI.
-->

---

<p class="kicker">Evidência · gasto</p>

## Dinheiro: fechado lidera, mas a margem caiu

<div class="nums c3">
<div class="n"><b>69% → 40%</b><span>share de gasto da Anthropic, mesmo com o gasto nela crescendo 8x</span></div>
<div class="n"><b>55 → 27 pts</b><span>vantagem da Anthropic sobre o segundo lugar</span></div>
<div class="n warn"><b>&lt;2% → 25%</b><span>do gasto foi para Z.ai e Moonshot somadas</span></div>
</div>

<p class="small" style="margin-top:34px">Anthropic, OpenAI e Google juntas: 9 em cada 10 dólares em dez/2025, 3 em cada 5 em nov/2026.</p>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a></p>

<!--
FALA (50s): Agora o dinheiro. A Anthropic liderou o gasto em todos os meses, e o gasto nela cresceu oito vezes, mas a fatia caiu de 69 pra 40%, e a vantagem sobre o segundo caiu de 55 pra 27 pontos. Quem cresceu foram dois laboratórios chineses de modelo aberto, Z.ai e Moonshot, que juntos saíram de menos de 2% pra 25% do gasto. As três grandes americanas juntas caíram de nove em cada dez dólares pra três em cada cinco. Importante: essa queda vem muito dos times gigantes, acima de 10 bilhões de tokens por mês. A leitura deles é que viraram dois mercados: modelo de ponta pra planejar e pras tarefas críticas, e modelo barato pro volume.
-->

---

<p class="kicker">Evidência · por tamanho de time</p>

## Quanto mais volume, mais modelo aberto

<div class="duo" style="grid-template-columns:1.25fr 0.75fr">
<div class="print" style="width:560px"><div class="barra">vercel.com/blog · tabela</div><img src="img/02-vercel-estado-ia/tabela.png" alt="Print de vercel.com/blog · tabela"></div>
<ul class="pts">
<li>Acima de 10 bi tokens/mês: <b>63,7%</b> dos tokens em aberto</li>
<li>Mas só <b>33,6%</b> do gasto: token não é dólar</li>
<li>Time mediano: fechado custa <b>~3x</b> por token</li>
</ul>
</div>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a></p>

<!--
FALA (40s): Essa tabela é a mais útil do relatório. Ela quebra por tamanho do time. Time pequeno, abaixo de 10 milhões de tokens por mês, manda 9% dos tokens pra modelo aberto. Time gigante, acima de 10 bilhões, manda 64%. Mas olha a coluna do gasto: no time gigante, 64% dos tokens viram só 34% do gasto. É a diferença entre contar token e contar dinheiro. E pro time mediano, modelo fechado custa umas três vezes mais por token. Pra gente, que é time pequeno ou médio, a economia aparece quando o volume cresce.
-->

---

<p class="kicker">Evidência · portfólio de modelos</p>

## Time grande usa mais IA pelo mesmo preço

<div class="nums c2">
<div class="n"><b>21 modelos</b><span>no time típico de alto consumo, a US$ 4,36 por milhão de tokens de saída (preço de lista médio)</span></div>
<div class="n warn"><b>2 modelos</b><span>no time típico de baixo consumo, a US$ 8,57 por milhão de tokens de saída</span></div>
</div>

<p class="small" style="margin-top:34px">Mesmos times, dez/2025 vs nov/2026: o time grande típico fez ~40% mais requests pelo mesmo gasto; o pequeno fez 6x mais requests e gastou 5x mais.</p>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a></p>

<!--
FALA (35s): Esse é o achado que eu acho mais acionável. O time típico de alto consumo usa 21 modelos, abertos e fechados, a um preço médio de 4,36 dólares por milhão de tokens de saída. O de baixo consumo usa dois modelos, das três grandes, a 8,57. Resultado: comparando os mesmos times de um ano pro outro, o grande fez uns 40% mais chamadas pelo mesmo gasto, e o pequeno fez seis vezes mais chamadas gastando cinco vezes mais. A vantagem não é ter muitos modelos, é conseguir trocar o modelo de um workload com segurança.
-->

---

<p class="kicker">Evidência · agentes</p>

## 89% do gasto é agente? O piso é 3 em 10

<div class="print" style="width:860px"><div class="barra">vercel.com/blog · agents</div><img src="img/02-vercel-estado-ia/agentes-piso.png" alt="Print de vercel.com/blog · agents"></div>

<div class="nums c2" style="margin-top:22px">
<div class="n"><b>3 em 10</b><span>dólares vêm de agentes que se identificam (o piso)</span></div>
<div class="n warn"><b>89%</b><span>do gasto tem "formato de agente" pela estimativa deles</span></div>
</div>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a></p>

<!--
FALA (40s): O número que vai aparecer em todo post é "agentes são quase 90% do gasto". Mas lê o print: medindo só o software que se identifica como agente, tipo Claude Code e Codex, dá um em cada oito requests e três em cada dez dólares. Eles mesmos chamam isso de piso. O 89% vem de uma estimativa pelo formato do tráfego: entrada longa, contexto reutilizado, muitas chamadas, saída curta. É uma estimativa razoável, mas é estimativa. Se alguém citar o 89 na reunião, vale lembrar do piso.
-->

---

<p class="kicker">Evidência · troca de modelo</p>

## Modelo novo derruba o antigo em semanas

<div class="nums c2">
<div class="n warn"><b>3 em 4</b><span>modelos perderam metade da fatia de gasto em até um mês depois do sucessor</span></div>
<div class="n"><b>65%</b><span>dos requests de novembro foram para modelos com menos de 3 meses</span></div>
</div>

<p class="quote m" style="margin-top:34px">"migrating workloads to newer, cheaper models as they ship, and routing simpler requests to faster models"</p>
<p class="trad">migrar workloads para modelos mais novos e baratos assim que saem, e mandar pedidos simples para modelos mais rápidos. (Henrique Aveiro, Zapier)</p>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a></p>

<!--
FALA (35s): E o ritmo de troca é absurdo. Três em cada quatro modelos perderam metade da fatia de gasto em até um mês depois que saiu o sucessor. Em novembro, 65% dos requests foram pra modelos com menos de três meses de vida. A citação do Zapier no relatório resume a estratégia: migrar o workload pro modelo mais novo e barato quando sai, e mandar pedido simples pra modelo rápido. Isso só funciona se a troca de modelo for barata no nosso código.
-->

---

<p class="kicker">Contrapontos</p>

## Leia com filtro: é o vendedor medindo o próprio produto

<div class="print" style="width:760px"><div class="barra">vercel.com/blog · methodology</div><img src="img/02-vercel-estado-ia/metodo.png" alt="Print de vercel.com/blog · methodology"></div>

<ul class="pts warn" style="margin-top:24px">
<li>Gasto <b>a preço de lista</b>, não fatura real, e de <b>um gateway só</b></li>
<li>Quem usa gateway já é quem quer <b>trocar de modelo</b>: amostra enviesada</li>
<li>A Vercel <b>vende</b> o gateway que o relatório recomenda</li>
</ul>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a>, seção Methodology</p>

<!--
FALA (40s): Agora a parte crítica. Primeiro, o próprio método diz: gasto é estimado a preço de lista, não é dado de cobrança. Desconto, cache e contrato enterprise não entram. Segundo, é um gateway só. Quem usa um gateway multi-modelo já é justamente quem quer trocar de modelo, então o "open-weight virou maioria" pode estar inflado em relação ao mercado todo. E terceiro, a Vercel vende esse gateway, então a conclusão "use muitos modelos" é boa pra ela. Os dados são reais e úteis, mas não são o mercado inteiro.
-->

---

<p class="kicker">Na prática · segunda-feira</p>

## O que isso muda pra gente

<ol class="check">
<li><span>Listar onde a gente chama LLM, com modelo e custo por mês</span></li>
<li><span>Chamar modelo por uma camada única, não direto no SDK de cada provedor<small>trocar de modelo vira mudança de config</small></span></li>
<li><span>Um eval pequeno por workload, pra trocar com segurança</span></li>
<li><span>Testar 1 workload de volume num modelo aberto, com host que atende nosso compliance</span></li>
</ol>

<p class="fonte">Fonte: <a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a>; adaptação nossa</p>

<!--
FALA (45s): O que isso muda pra gente, de forma prática. Um: saber onde a gente chama LLM hoje, qual modelo e quanto custa por mês, porque sem isso não dá pra decidir nada. Dois: chamar modelo por uma camada única, um gateway ou uma lib de abstração, pra troca de modelo ser config e não refactor. Três: um eval pequeno por workload, uns 20 casos, que é o que o relatório chama de encontrar o modelo certo pro workload. E quatro: pegar um workload de volume, tipo classificação ou resumo, e testar num modelo aberto. O relatório mostra que 96 centavos de cada dólar gasto em modelo aberto chinês vão pra hosts americanos, justamente por compliance, então dá pra escolher onde roda.
-->

---

<p class="kicker">Pra discutir</p>

## Perguntas pra sala

<ul class="pts">
<li>Quantos modelos a gente usa hoje, e <b>quanto custa trocar um</b>?</li>
<li>Qual workload nosso é <b>volume</b> e poderia ir pra modelo aberto?</li>
<li>Quem é <b>dono do custo de IA</b> aqui, por feature?</li>
</ul>

<!--
FALA (90s): Antes de fechar, três perguntas pra gente discutir uns minutos. Quantos modelos a gente usa e quanto trabalho dá trocar um deles? Qual workload nosso é de volume, tipo classificação ou resumo, e poderia testar um modelo aberto? E quem acompanha o custo de IA por feature? Se ninguém souber responder a última, esse é o primeiro passo.
-->

---

<!-- _class: fecho -->

<p class="kicker">Pra levar</p>

## A vantagem não é escolher o melhor modelo. É conseguir trocar de modelo barato e com segurança.

<!--
FALA (15s): Fechando: o mercado de modelo muda todo mês. Quem ganha não é quem acerta o modelo, é quem consegue trocar rápido e com segurança.
-->

---

<p class="kicker">Fontes</p>

## Fontes lidas

<ul class="fontes">
<li><a href="https://vercel.com/blog/the-state-of-production-ai-in-2026">Vercel: The State of Production AI in 2026</a> (inclui a seção Methodology &amp; data)</li>
<li><a href="https://x.com/vercel/status/2130724192014459174">Post da Vercel no X sobre o relatório</a></li>
<li><a href="https://x.com/swyx/status/2130557467268632965">Comentário do @swyx sobre tokens vs dólares</a></li>
</ul>

<!--
FALA (10s): A fonte principal é o relatório, com a seção de metodologia. O deck fica publicado no site do radar.
-->
