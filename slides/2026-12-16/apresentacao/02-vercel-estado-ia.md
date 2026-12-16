---
marp: true
theme: radar-apresentacao
paginate: true
lang: pt-BR
title: "O estado da IA em produção em 2026"
---
<!-- _class: capa cor-azul -->

# O estado da IA em produção em 2026

<p>Um ano de tráfego pago no AI Gateway da Vercel: quais modelos, quanto custa e quanto é agente</p>

<p class="autor">Mateus Bentes, Radar Tech, 16/12/2026, ~9 min</p>

<!-- FALA (30s): Essa pauta é sobre dinheiro e escolha de modelo. A Vercel publicou um relatório com um ano de tráfego pago do AI Gateway dela, que é um proxy por onde muita empresa chama LLM. Dá pra ver quem está gastando onde, quanto dos tokens já vai pra modelo aberto e o peso dos agentes. Vou mostrar os números com o print do relatório e no fim o que eu acho que muda pra gente, com as ressalvas. -->

---
<!-- _class: numero cor-azul -->

<div class="n">7% → 62%</div>

<p>dos tokens no AI Gateway foram pra modelos open-weight, de dezembro de 2025 a novembro de 2026</p>

<p class="apoio">Vercel, The State of Production AI in 2026 [1]</p>

<!-- FALA (35s): O número que abre o relatório: em dezembro do ano passado, 7% dos tokens iam pra modelo de pesos abertos. Em novembro, 62%. Chegou a passar de três quartos em setembro. Ou seja, em volume, modelo aberto já é maioria. Mas segura esse número, porque volume não é dinheiro, e isso vai aparecer daqui a pouco. Esse é o relatório, publicado dia 9 no blog da Vercel. Base: tráfego anônimo e agregado de times pagantes do AI Gateway, de dezembro de 2025 a novembro de 2026. -->

---
<!-- _class: vert cor-azul -->

## Modelo aberto virou maioria dos tokens, não do dinheiro

<figure><img src="img/02-vercel-estado-ia/open-weight-share.png" alt="Gráfico da fatia open-weight em tokens e gasto"><figcaption>Vercel [1]</figcaption></figure>

<!-- FALA (30s): Esse gráfico mostra a diferença que mais importa no relatório. A linha de tokens passa da metade no meio do ano. A de gasto sobe bem menos. Ou seja, modelo aberto ganhou o volume, mas o dinheiro ainda vai em boa parte pros modelos fechados, que são umas três vezes mais caros por token pro time mediano. O @swyx comentou exatamente isso no X: contar token e contar dólar contam histórias diferentes. -->

---
<!-- _class: vert cor-azul -->

## No dinheiro, a fatia da Anthropic caiu de 69% para 40%

<figure class="escuro"><img src="img/02-vercel-estado-ia/ano-em-modelos.png" alt="Gráfico da fatia de gasto por modelo ao longo do ano"><figcaption>Vercel [1]</figcaption></figure>

<!-- FALA (45s): Agora o dinheiro. A Anthropic liderou o gasto em todos os meses, e o gasto nela cresceu oito vezes, mas a fatia caiu de 69 pra 40%, e a vantagem sobre o segundo caiu de 55 pra 27 pontos. Quem cresceu foram dois laboratórios chineses de modelo aberto, Z.ai e Moonshot, que juntos saíram de menos de 2% pra 25% do gasto. As três grandes americanas juntas caíram de nove em cada dez dólares pra três em cada cinco. Importante: essa queda vem muito dos times gigantes, acima de 10 bilhões de tokens por mês. A leitura deles é que viraram dois mercados: modelo de ponta pra planejar e pras tarefas críticas, e modelo barato pro volume. -->

---
<!-- _class: vert cor-azul -->

## Quanto maior o time, mais aberto o modelo

<figure><img src="img/02-vercel-estado-ia/tabela.png" alt="Tabela de open-weight por tamanho de time"><figcaption>Vercel [1]</figcaption></figure>

<!-- FALA (35s): Essa tabela é a mais útil do relatório. Ela quebra por tamanho do time. Time pequeno, abaixo de 10 milhões de tokens por mês, manda 9% dos tokens pra modelo aberto. Time gigante, acima de 10 bilhões, manda 64%. Mas olha a coluna do gasto: no time gigante, 64% dos tokens viram só 34% do gasto. É a diferença entre contar token e contar dinheiro. E pro time mediano, modelo fechado custa umas três vezes mais por token. Pra gente, que é time pequeno ou médio, a economia aparece quando o volume cresce. -->

---
<!-- _class: vert cor-azul -->

## Quem usa mais IA usa mais modelos, e paga menos por token

<figure><img src="img/02-vercel-estado-ia/como-times-compram.png" alt="Gráfico de como os times compram IA"><figcaption>Vercel [1]</figcaption></figure>

<!-- FALA (35s): Esse é o achado que eu acho mais acionável. O time típico de alto consumo usa 21 modelos, abertos e fechados, a um preço médio de 4,36 dólares por milhão de tokens de saída. O de baixo consumo usa dois modelos, das três grandes, a 8,57. Resultado: comparando os mesmos times de um ano pro outro, o grande fez uns 40% mais chamadas pelo mesmo gasto, e o pequeno fez seis vezes mais chamadas gastando cinco vezes mais. A vantagem não é ter muitos modelos, é conseguir trocar o modelo de um workload com segurança. -->

---
<!-- _class: vert cor-azul -->

## Agente é no mínimo 3 em cada 10 dólares. O 89% é estimativa

<figure><img src="img/02-vercel-estado-ia/agentes-share.png" alt="Gráfico da fatia de agentes no gasto"><figcaption>Vercel [1]</figcaption></figure>

<!-- FALA (35s): O número que vai aparecer em todo post é "agentes são quase 90% do gasto". Mas lê o print: medindo só o software que se identifica como agente, tipo Claude Code e Codex, dá um em cada oito requests e três em cada dez dólares. Eles mesmos chamam isso de piso. O 89% vem de uma estimativa pelo formato do tráfego: entrada longa, contexto reutilizado, muitas chamadas, saída curta. É uma estimativa razoável, mas é estimativa. Se alguém citar o 89 na reunião, vale lembrar do piso. -->

---
<!-- _class: vert cor-azul -->

## Em novembro, 65% dos requests foram pra modelos com menos de 3 meses

<figure><img src="img/02-vercel-estado-ia/idade-modelos.png" alt="Gráfico da idade dos modelos usados"><figcaption>Vercel [1]</figcaption></figure>

<!-- FALA (15s): E o ritmo de troca é absurdo. Três em cada quatro modelos perderam metade da fatia de gasto em até um mês depois que saiu o sucessor. Em novembro, 65% dos requests foram pra modelos com menos de três meses de vida. -->

---
<!-- _class: citacao cor-azul -->

<blockquote><p>“…migrating workloads to newer, cheaper models as they ship, and routing simpler requests to faster models”</p></blockquote>

<p class="trad">migrar workloads pra modelos mais novos e baratos assim que saem, e mandar pedido simples pra modelo mais rápido</p>

<p class="quem">Henrique Aveiro, Zapier, no relatório da Vercel [1]</p>

<!-- FALA (20s): A citação do Zapier no relatório resume a estratégia de quem tá surfando isso: migrar o workload pro modelo mais novo e barato quando ele sai, e mandar pedido simples pra modelo rápido. Isso só funciona se a troca de modelo for barata no nosso código, com eval pronto pra conferir que nada quebrou. -->

---

<!-- _class: cor-azul -->
## É estimativa a preço de lista, de um gateway só

<figure><img src="img/02-vercel-estado-ia/metodo.png" alt="Trecho da metodologia do relatório"><figcaption>Vercel, seção de metodologia [1]</figcaption></figure>

<!-- FALA (35s): Agora a parte crítica. Primeiro, o próprio método diz: gasto é estimado a preço de lista, não é dado de cobrança. Desconto, cache e contrato enterprise não entram. Segundo, é um gateway só. Quem usa um gateway multi-modelo já é justamente quem quer trocar de modelo, então o "open-weight virou maioria" pode estar inflado em relação ao mercado todo. E terceiro, a Vercel vende esse gateway, então a conclusão "use muitos modelos" é boa pra ela. Os dados são reais e úteis, mas não são o mercado inteiro. -->

---
<!-- _class: frase cor-azul -->

## A vantagem não é acertar o modelo. É conseguir trocar de modelo barato e com segurança.

<!-- FALA (80s): O que isso muda pra gente, de forma prática. Um: saber onde a gente chama LLM hoje, qual modelo e quanto custa por mês, porque sem isso não dá pra decidir nada. Dois: chamar modelo por uma camada única, um gateway ou uma lib de abstração, pra troca de modelo ser config e não refactor. Três: um eval pequeno por workload, uns 20 casos, que é o que o relatório chama de encontrar o modelo certo pro workload. E quatro: pegar um workload de volume, tipo classificação ou resumo, e testar num modelo aberto. O relatório mostra que 96 centavos de cada dólar gasto em modelo aberto chinês vão pra hosts americanos, justamente por compliance, então dá pra escolher onde roda. Antes de fechar, três perguntas pra gente discutir uns minutos. Quantos modelos a gente usa e quanto trabalho dá trocar um deles? Qual workload nosso é de volume, tipo classificação ou resumo, e poderia testar um modelo aberto? E quem acompanha o custo de IA por feature? Se ninguém souber responder a última, esse é o primeiro passo. Fechando: o mercado de modelo muda todo mês. Quem ganha não é quem acerta o modelo, é quem consegue trocar rápido e com segurança. -->

---
<!-- _class: referencias cor-azul -->

## Referências

1. [Vercel: The State of Production AI in 2026 (relatório e metodologia)](https://vercel.com/blog/the-state-of-production-ai-in-2026)
2. [Post da Vercel no X sobre o relatório](https://x.com/vercel/status/2130724192014459174)
3. [Comentário do @swyx sobre tokens vs dólares](https://x.com/swyx/status/2130557467268632965)

<p class="nota">Deck publicado em matbentes.github.io/radar-semanal</p>

<!-- FALA (10s): A fonte principal é o relatório, com a seção de metodologia. O deck fica publicado no site do radar. -->
