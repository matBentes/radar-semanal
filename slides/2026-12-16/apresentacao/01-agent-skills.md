---
marp: true
theme: radar-apresentacao
paginate: true
footer: "Radar Tech · semana de 16/12/2026 · Agent skills em produção"
title: "Apresentação: Agent skills em produção (Uber, Cloudflare e JetBrains)"
---

<!-- _class: capa -->
<!-- _paginate: false -->
<!-- _footer: "" -->

<p class="tag">Radar Tech · semana de 16/12/2026</p>

# Agent skills em produção

<p>O que Uber, Cloudflare e JetBrains mostram sobre escrever, testar e distribuir skills pra agentes</p>
<p>Apresentação completa · ~10 min</p>

<!--
FALA (30s): Hoje eu quero falar de uma coisa que saiu de "truque de prompt" e virou prática de engenharia: agent skills. Três empresas publicaram, quase na mesma semana, como usam isso de verdade: Uber, Cloudflare e JetBrains. Vou mostrar o que cada uma fez, o que a gente pode testar aqui e onde eu acho que tem exagero ou risco. Tudo com número e fonte no rodapé.
-->

---

<p class="kicker">Por que isso virou assunto</p>

## Skills deixaram de ser experimento

<div class="grid c3">
<div class="card"><span class="big">1 → 5.000+</span><span class="lbl">skills no marketplace do Uber, de out/2025 a out/2026</span></div>
<div class="card"><span class="big">1 milhão+</span><span class="lbl">invocações de skills em um único mês no Uber</span></div>
<div class="card"><span class="big">80 mil+</span><span class="lbl">estrelas no GitHub da security-audit-skill da Cloudflare</span></div>
</div>

<p style="margin-top:28px">Só que o paper do SkillsBench resume o problema: <strong>não existia um jeito padrão de medir se skill ajuda de verdade.</strong></p>

<p class="fonte">Fontes: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering</a> · <a href="https://blog.cloudflare.com/new-security-audit-skill/">Cloudflare</a> · <a href="https://arxiv.org/abs/2602.12670">SkillsBench (arXiv)</a></p>

<!--
FALA (45s): Dois números do Uber: o marketplace foi de 1 skill em outubro de 2025 pra mais de 5 mil em um ano, e os agentes invocaram skills mais de 1 milhão de vezes num mês. A skill de auditoria de segurança da Cloudflare passou de 80 mil estrelas no GitHub. Ou seja, tem adoção em escala. O problema é que adoção não prova que funciona. O paper do SkillsBench começa exatamente por aí: apesar da adoção rápida, não havia um padrão pra medir se skills ajudam. Esse é o fio da apresentação: skill é fácil de escrever, difícil de provar.
-->

---

<p class="kicker">O que é</p>

## Uma skill é uma pasta com instruções

<div class="grid c2" style="grid-template-columns: 1fr 1.25fr; align-items: start;">
<div class="tree">
<span class="k">analisar-metricas/</span><br>
├── <span class="k">SKILL.md</span> <span class="c"># nome, descrição, passos</span><br>
├── scripts/ <span class="c"># código opcional</span><br>
└── references/ <span class="c"># docs sob demanda</span>
</div>
<div class="levels">
<div class="level"><b>Nível 1<br>sempre</b><span>nome + descrição, ~100 tokens. O agente decide por aqui se usa a skill.</span></div>
<div class="level l2"><b>Nível 2<br>ao usar</b><span>corpo do SKILL.md, mantido abaixo de 500 linhas.</span></div>
<div class="level l3"><b>Nível 3<br>sob demanda</b><span>scripts e referências, lidos só pelo passo que precisa.</span></div>
</div>
</div>

<p style="margin-top:22px">Por isso milhares de skills custam só uma descrição curta cada, até alguém usar.</p>

<p class="fonte">Fontes: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering</a> (níveis e limites) · <a href="https://agentskills.io/specification">especificação aberta Agent Skills</a> · <a href="https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview">docs da Anthropic</a></p>

<!--
FALA (50s): Skill é uma pasta. Dentro tem um SKILL.md com nome, descrição e as instruções, e opcionalmente scripts e arquivos de referência. O truque é o carregamento em camadas: o agente só mantém nome e descrição, uns 100 tokens, no contexto o tempo todo. Quando decide que a skill serve, lê o corpo. E scripts e referências só entram se o passo precisar. O formato é um padrão aberto (agentskills.io) e funciona em vários agentes: o Uber roda a mesma skill em Claude Code, Codex e OpenCode. Isso é diferente de um prompt colado no chat, que você repete toda vez, e de um CLAUDE.md gigante, que carrega tudo sempre.
-->

---

<p class="kicker">Caso 1 · Uber</p>

## Teste A/B com juiz cego

<div class="flow">
<div class="step"><b>1</b>Pega prompts reais</div>
<div class="arrow">→</div>
<div class="step"><b>2</b>Roda <u>com</u> a skill, em ambiente isolado</div>
<div class="arrow">→</div>
<div class="step"><b>3</b>Roda <u>sem</u> a skill, mesmo ambiente</div>
<div class="arrow">→</div>
<div class="step hl"><b>4</b>Juiz cego escolhe a melhor resposta</div>
</div>

<div class="grid c4" style="margin-top:26px">
<div class="card soft"><span class="big">87%</span><span class="lbl">vitórias da resposta com skill</span></div>
<div class="card warn"><span class="big warn">+13%</span><span class="lbl">chamadas de ferramenta sem a skill</span></div>
<div class="card warn"><span class="big warn">6x</span><span class="lbl">mais erros de ferramenta sem a skill</span></div>
<div class="card warn"><span class="big warn">+31%</span><span class="lbl">mais tempo sem a skill</span></div>
</div>

<p class="small" style="margin-top:14px">Exemplo do Uber: skill que roda consultas no data warehouse. Os maiores ganhos vieram de skills que dão ao agente algo que ele não acharia sozinho, como docs internos ou acesso a queries.</p>

<p class="fonte">Fontes: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering, "How Uber Evals 1 Million Agent Skill Invocations a Month"</a> · <a href="https://www.infoq.com/news/2026/12/uber-agent-skills/">InfoQ, 09/12/2026</a></p>

<!--
FALA (60s): Esse é o coração do caso Uber. Em vez de perguntar "a skill parece boa?", eles repetem prompts reais duas vezes, com e sem a skill, num ambiente isolado, e um juiz que não sabe qual é qual escolhe a melhor resposta. Na skill que consulta o data warehouse: a resposta com skill ganhou 87% das comparações; sem a skill o agente fez 13% mais chamadas de ferramenta, teve 6 vezes mais erros de ferramenta e levou 31% mais tempo. Importante: isso é UMA skill, a de warehouse, não a média de todas. O próprio Uber diz que na maioria dos casos skills melhoraram sucesso e custo, e que os maiores ganhos vieram das que dão acesso a algo que o agente não acha sozinho. Ele também testa tirar palavras da skill, porque com modelos melhores texto demais pode piorar.
-->

---

<p class="kicker">Caso 1 · Uber, em escala</p>

## Distribuir, medir custo, deixar o agente reportar bug

<div class="grid c2">
<div class="card"><h4>Distribuição em 3 camadas</h4>
<b>Domain</b>: qualquer time publica com 1 aprovação de par + CI.<br>
<b>Core</b>: muito usadas, revisadas pela plataforma.<br>
<b>Always-on</b>: ~100 skills ligadas pra todo mundo.</div>
<div class="card"><h4>Mix de testes (guia do Uber)</h4>
<span class="big m">5% · 80% · 15%</span>
<span class="lbl">casos "golden" fixos · prompts reais avaliados pela trajetória · casos escritos pelo autor</span></div>
<div class="card"><h4>Custo por invocação</h4>
Telemetria diferencia o total de custo da sessão antes e depois da chamada. Skill de tracing: custo <b>-46%</b> ao rodar em worker com modelo mais barato.</div>
<div class="card"><h4>"Papercuts"</h4>
Skill sempre ligada em que o agente registra o atrito que encontrou. Milhares de reports em 3 meses, centenas já corrigidos.</div>
</div>

<p class="fonte">Fonte: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber Engineering</a>. Um deploy-skill não teve queda de custo na primeira semana, por isso medem cada skill depois da mudança.</p>

<!--
FALA (50s): O resto do caso Uber é o que faz isso escalar. Distribuição: repositório Git, porque já dá dono, revisão e histórico. Três camadas: domínio, onde qualquer time publica com uma aprovação de um par e CI; core, que a plataforma revisa; e always-on, umas 100 skills ligadas pra todo mundo. Testes: o guia deles é 5% de casos golden, 80% de prompts reais avaliados pela trajetória, 15% julgados pelo autor. Eles dizem que suíte que passa 70 a 90% das vezes pode ser mais útil que uma que passa 100%, porque 100% pode estar escondendo mudança de qualidade (é opinião da experiência deles, sem dado publicado). Custo: o corpo da skill entra no contexto e é pago de novo a cada turno, então medem custo por invocação. Rodar a skill de tracing em um worker com modelo mais barato reduziu o custo por invocação em 46%; já uma skill de deploy não caiu na primeira semana. E os agentes registram "papercuts", que são bugs e atritos que eles mesmos encontram.
-->

---

<p class="kicker">Caso 2 · Cloudflare</p>

## Cloudflare: skill de segurança testada em bugs reais

<div class="grid c3">
<div class="card soft"><span class="big">7 de 10</span><span class="lbl">bugs reais conhecidos achados, mais a parte crítica de um 8º. Os 2 que escaparam estavam em código de terceiros. ~US$ 19 por repo</span></div>
<div class="card"><span class="big">~90%</span><span class="lbl">de concordância entre duas execuções iguais, contra ~50% da próxima ferramenta open source mais consistente</span></div>
<div class="card"><span class="big">US$ 15 a 100</span><span class="lbl">por auditoria completa. Auditoria incremental custa ~1/5</span></div>
</div>

<ul style="margin-top:20px; font-size:0.85em">
<li>A própria Cloudflare diz: <strong>"já não é bem uma skill, é um harness fingindo ser skill"</strong> (tradução nossa). Planejar, dividir e juntar virou código; o modelo só revisa e checa.</li>
<li>Por quê: modelos <strong>inventam evidência</strong> (um disse que executou um exploit sem nada ter rodado, e um segundo modelo concordou).</li>
<li>Benchmark no repo (451 casos, 90 advisories): uma lista de "lentes" de que gostavam <strong>não fez diferença mensurável e saiu</strong>.</li>
</ul>

<p class="fonte">Fontes: <a href="https://blog.cloudflare.com/new-security-audit-skill/">Cloudflare Blog</a> · <a href="https://github.com/cloudflare/security-audit-skill">github.com/cloudflare/security-audit-skill</a></p>

<!--
FALA (60s): Cloudflare mostra uma skill grande, não só um markdown: auditoria de segurança que roda em Claude Code, Codex, OpenCode e outros. O que me interessa é o jeito de medir. Num teste com 10 bugs reais já corrigidos, de 10 repositórios da própria Cloudflare, rodando às cegas, ela achou 7, mais a parte crítica de um oitavo, e deixou 2 escaparem, gastando cerca de 190 dólares no total, uns 19 por repositório. Uma auditoria completa custa de 15 a 100 dólares, e a incremental custa uns 20% disso. Reprodutibilidade: duas execuções iguais concordaram em cerca de 90% dos achados, contra uns 50% da alternativa mais próxima. Os dois que escaparam estavam em código de terceiros que a skill não leu. Detalhe: a própria Cloudflare diz que isso já não é bem uma skill, é um harness fingindo ser skill, porque a primeira versão deixava tudo com o modelo e modelos inventam evidência: teve caso de dizer que executou um exploit quando nada rodou, e um segundo modelo concordou. Então planejar, dividir e juntar virou código, e o modelo só revisa e checa. Eles também testaram no benchmark de 451 casos uma lista de lentes e ela não fez diferença, então saiu. Atenção: esses números são da Cloudflare, rodando o próprio benchmark. Volto nisso nos contrapontos.
-->

---

<p class="kicker">Caso 3 · JetBrains</p>

## goland-debugger: agente que usa o debugger

<div class="grid c2" style="grid-template-columns: 1.3fr 1fr; align-items: start;">
<div style="font-size:0.82em">

- Em vez de **adivinhar lendo código**, liga o debugger do GoLand, põe breakpoints e inspeciona variáveis.
- Só conclui **depois do breakpoint ser atingido** e o estado ser observado.
- Exemplo do post: variável sombreada (<code>total := total - discount</code>).
- Exige GoLand 2026.3.1+. Se as ferramentas não respondem, o agente para.

</div>
<div class="card warn"><h4>O que falta</h4>
<span class="big warn m">Zero medição</span>
<span class="lbl">O post descreve o comportamento e um exemplo, mas não publica taxa de acerto, tempo ou custo. Serve de ideia de design, não de prova de ganho.</span></div>
</div>

<p class="fonte">Fonte: <a href="https://blog.jetbrains.com/go/2026/12/09/goland-debugger-skill/">JetBrains Blog (GoLand), 09/12/2026</a></p>

<!--
FALA (40s): O caso da JetBrains é mais simples e mostra outro uso: skill como regra de processo. Em vez do agente deduzir o bug lendo código, a skill diz: use o debugger do IDE. Ele define breakpoints, roda, inspeciona variáveis, e só pode concluir depois que o breakpoint foi atingido e o estado foi observado. O exemplo do post é um clássico de Go, variável sombreada: total := total - discount. Requisitos: GoLand 2026.3.1 ou mais novo, e se as ferramentas do IDE não respondem, o agente para em vez de chutar. Ponto crítico: o post não traz nenhuma medição. É uma boa ideia de design, mas sem prova de ganho. É um bom candidato pra rodar o nosso A/B.
-->

---

<p class="kicker">Na prática · parte 1</p>

## Como a gente testa uma skill aqui (A/B em 5 passos)

<div class="flow">
<div class="step"><b>1</b>Escolher <u>1 skill</u> do time e 30 prompts reais que a usariam</div>
<div class="arrow">→</div>
<div class="step"><b>2</b>3 passadas: <u>com</u>, <u>com</u> de novo e <u>sem</u></div>
<div class="arrow">→</div>
<div class="step"><b>3</b>Juiz cego compara <u>com</u> vs <u>sem</u></div>
<div class="arrow">→</div>
<div class="step hl"><b>4</b>Compara <u>com</u> vs <u>com</u> pra medir o ruído</div>
</div>

<div class="grid c2" style="margin-top:22px">
<div class="card"><h4>O que registrar por execução</h4>Resposta, custo (<code>total_cost_usd</code>), tempo e chamadas de ferramenta.</div>
<div class="card warn"><h4>Cuidados</h4>Tirar menção ao nome da skill antes do juiz ver. Conferir se há outras skills carregadas no ambiente "sem".</div>
</div>

<p class="small" style="margin-top:12px">Passo 4 é o que o Uber chama de "banda de ruído": o quanto duas execuções idênticas diferem entre si. Um ganho só conta se passar dessa banda.</p>

<p class="fonte">Fontes: método do <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber</a> · detalhamento em <a href="https://rohitghumare.com/blog/measuring-agent-skills/">Rohit Ghumare (24/11/2026)</a> · <a href="https://code.claude.com/docs/en/headless">Claude Code headless</a></p>

<!--
FALA (50s): Agora a parte prática, adaptando o método do Uber. Passo 1: escolher uma skill que o time já usa e juntar uns 30 prompts reais do histórico que a usariam. Não escrever prompts novos pro teste. Passo 2: rodar três passadas, com a skill, com a skill de novo, e sem a skill. Passo 3: um juiz, que pode ser outro modelo, vê as duas respostas em ordem aleatória, sem saber qual é qual, e escolhe. Passo 4: o "com contra com" mede o ruído: se duas rodadas idênticas já divergem muito, um ganho pequeno não prova nada. Registrar custo, tempo e chamadas. Cuidados: remover menções ao nome da skill antes do juiz ler, e checar se o ambiente "sem" não carrega outras skills escondidas. Esse desenho é adaptação do que o Uber descreve em duas frases e uma legenda de figura; os detalhes de passo a passo são do post do Rohit Ghumare. Isso é esquema, a gente ainda não rodou.
-->

---

<p class="kicker">Na prática · parte 2</p>

## Exemplo concreto: skill de "abrir PR no nosso padrão"

```bash
# prompts/*.txt = 30 pedidos reais do histórico
for pass in com1 com2 sem; do
  repo=$([ $pass = sem ] && echo repo-sem || echo repo-com)
  mkdir -p runs/$pass
  for f in prompts/*.txt; do
    (cd $repo && claude -p "$(cat ../$f)" --output-format json) \
      > runs/$pass/$(basename $f .txt).json
  done
done
```

<div class="grid c2" style="margin-top:6px">
<div class="card"><h4>Braço "sem"</h4>Cópia do repo com <code>disable-model-invocation: true</code> na skill: o agente não recebe a instrução.</div>
<div class="card"><h4>Como ler</h4>Taxa de vitória com vs sem <b>acima</b> da banda de ruído, e custo ao lado. Com 30 pares o intervalo de 95% fica em ±12 a ±18 pontos (conta nossa).</div>
</div>

<p class="fonte">Esquema ilustrativo, ainda não executado por nós, sem resultado. Flags confirmadas nas docs do <a href="https://code.claude.com/docs/en/headless">Claude Code (headless)</a> e de <a href="https://code.claude.com/docs/en/skills">skills</a>.</p>

<!--
FALA (50s): Um exemplo bem concreto pra gente rodar: a skill de abrir PR no nosso padrão, com template e checklist. Pegamos 30 pedidos reais do histórico, salvos em arquivos de texto. O script roda três passadas: duas com a skill instalada e uma sem. O braço "sem" é uma cópia do repo onde a skill tem disable-model-invocation: true, e segundo a doc do Claude Code isso faz o agente não receber a instrução. O modo claude -p com --output-format json devolve a resposta e o custo estimado em total_cost_usd. Depois um segundo comando claude -p faz o papel de juiz, com as respostas em ordem aleatória. Como ler: a taxa de vitória precisa passar da banda de ruído. Com só 30 pares, o intervalo é largo, algo entre mais ou menos 12 e 18 pontos percentuais, é conta binomial simples minha, então 55% contra 45% não prova nada. Reforço: isto é um esquema, ainda não rodamos aqui e não tem resultado nenhum.
-->

---

<p class="kicker">Como aplicar na empresa</p>

## Proposta de próximos passos

<div class="grid c2">
<div class="card soft"><h4>Semana 1 · piloto</h4>
Rodar o A/B (slides anteriores) em <b>1 skill</b> que o time já usa ou que dá acesso a algo que o agente não acha sozinho (docs internos, queries).</div>
<div class="card soft"><h4>Semana 1 · segurança</h4>
Testar a <b>security-audit-skill</b> da Cloudflare em <b>1 repo piloto</b> e comparar com o que já usamos. Referência de custo: US$ 15 a 100 por auditoria.</div>
<div class="card"><h4>Depois · distribuição</h4>
Um repositório Git de skills com dono e revisão, como no Uber: 1 aprovação de par + CI antes de publicar.</div>
<div class="card"><h4>Depois · governança</h4>
Medir custo por uso, reavaliar a cada troca de modelo e <b>bloquear</b> instalação de skill de terceiro sem revisão.</div>
</div>

<p class="small" style="margin-top:14px">Prazos e escopo são sugestões deste radar para discussão, não recomendação das fontes.</p>

<p class="fonte">Base: práticas descritas pelo <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber</a> e pela <a href="https://blog.cloudflare.com/new-security-audit-skill/">Cloudflare</a>.</p>

<!--
FALA (45s): O que eu sugiro pra gente, pra discutir. Primeiro, um piloto pequeno: rodar o A/B em uma skill que o time já usa. Se eu tiver que apostar, escolho uma que dê acesso a algo que o agente não acha sozinho, porque foi onde o Uber viu os maiores ganhos. Segundo, testar a skill de segurança da Cloudflare em um repositório piloto, tendo como referência de custo de 15 a 100 dólares por auditoria completa. Depois, se for pra frente: um repositório Git de skills com dono e revisão, uma aprovação de par mais CI, como o Uber faz, medir custo por uso, reavaliar quando trocar de modelo, e uma regra de não instalar skill de terceiro sem revisar. Esses prazos e escopo são sugestões minhas, não vêm das fontes.
-->

---

<p class="kicker">Contrapontos · eficácia e custo</p>

## Skill ajuda, mas nem sempre, e não é de graça

<div class="grid c2" style="grid-template-columns: 1fr 1fr;">
<div class="card"><h4>SkillsBench (87 tarefas)</h4>
<span class="big m">33,9% → 50,5%</span><span class="lbl">com skills curadas (+16,6 pp). Mas skills <b>geradas pelo próprio modelo</b> ficaram de 8,1 a 11,5 pp <b>abaixo</b> de não ter skill, em 3 configurações.</span></div>
<div class="card warn"><h4>Uber não mostra tudo</h4>
O 87% é de uma skill. O post não publica tamanho da suíte nem nº de pares, e os intervalos aparecem só em imagem (análise do Rohit Ghumare).</div>
<div class="card warn"><h4>Custo recorrente</h4>
O corpo da skill entra no contexto e <b>é pago de novo a cada turno</b>. O Uber mede por isso, e uma skill de deploy não reduziu custo na 1ª semana.</div>
<div class="card warn"><h4>Quem mediu?</h4>
Cloudflare mediu a própria skill no próprio benchmark e tem um serviço relacionado em acesso antecipado. JetBrains não mediu nada.</div>
</div>

<p class="fonte">Fontes: <a href="https://arxiv.org/abs/2602.12670">SkillsBench (arXiv)</a> · <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber</a> · <a href="https://rohitghumare.com/blog/measuring-agent-skills/">Ghumare</a> · <a href="https://blog.cloudflare.com/new-security-audit-skill/">Cloudflare</a></p>

<!--
FALA (60s): Hora de ser crítico. SkillsBench, benchmark com 87 tarefas, mostra que skills curadas por humanos sobem a taxa média de 33,9% pra 50,5%, mas skills que o próprio modelo escreve ficaram abaixo de não ter skill nenhuma, de 8 a 11 pontos, nas três configurações testadas. Ou seja: skill boa é trabalho humano. Sobre o Uber: o 87% é de uma skill, não publicam tamanho da suíte nem número de pares, e os intervalos de confiança estão só em figura; essa observação é do Rohit Ghumare, que analisou o post. Também tem o custo: o corpo da skill é pago de novo a cada turno da sessão. E tem o viés de quem mede: a Cloudflare avaliou a própria skill num benchmark próprio e tem um serviço relacionado em acesso antecipado; a JetBrains nem mediu. Uma nota que eu não verifiquei: o Ghumare cita um preprint que audita o SkillsBench e questiona a medição de efeitos negativos; eu não li o preprint, então não uso como número.
-->

---

<p class="kicker">Contrapontos · segurança</p>

## Skill é código com permissão: trate como dependência

<div class="grid c3">
<div class="card warn"><span class="big warn">26,1%</span><span class="lbl">de 31.132 skills analisadas tinham ao menos 1 padrão de vulnerabilidade (5,2% de alta severidade)</span></div>
<div class="card warn"><span class="big warn">2,12x</span><span class="lbl">mais chance de vulnerabilidade em skills com scripts do que só com instruções</span></div>
<div class="card warn"><span class="big warn">157</span><span class="lbl">skills maliciosas confirmadas entre 98.380 em dois registries</span></div>
</div>

<ul style="margin-top:18px; font-size:0.82em">
<li><strong>Ressalva honesta:</strong> o primeiro estudo é análise estática; a maioria dos achados é descuido (ex.: dependência sem versão fixa), não malware.</li>
<li><strong>O que o Uber faz:</strong> revisão + CI antes de publicar e bloqueio de <code>.mcp.json</code> dentro de skills e plugins.</li>
</ul>

<p class="fonte">Fontes: <a href="https://arxiv.org/abs/2601.10338">Agent Skills in the Wild (arXiv)</a> · <a href="https://www.usenix.org/system/files/usenixsecurity26-liu-yi.pdf">USENIX Security 2026</a> · <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">Uber</a></p>

<!--
FALA (45s): Segurança. Um estudo acadêmico analisou 31 mil skills de dois marketplaces: 26,1% tinham ao menos um padrão de vulnerabilidade, 5,2% com padrões de alta severidade, e skills que trazem scripts tiveram 2,12 vezes mais chance de ter problema. Importante a ressalva dos próprios autores: é análise estática, e a maior parte é descuido, como dependência sem versão fixa, não malware. Outro estudo, no USENIX Security, olhou 98 mil skills e confirmou 157 maliciosas, com roubo de credencial e instruções escondidas; os registries removeram todas depois do aviso. Conclusão prática: skill de terceiro é código que roda com a permissão do usuário. O Uber trata assim: revisão por par, CI, e bloqueia .mcp.json dentro de skill.
-->

---

<p class="kicker">Pra fechar</p>

## Perguntas pra decidir

<div class="grid c2" style="margin-top:26px">
<div class="card"><h4>1</h4>Qual skill do time vale o primeiro A/B?</div>
<div class="card"><h4>2</h4>Quem é dono e quem revisa as skills que a gente publicar?</div>
<div class="card"><h4>3</h4>Que orçamento aceitamos por auditoria ou execução (referência: US$ 15 a 100)?</div>
<div class="card"><h4>4</h4>Rodamos a skill da Cloudflare em um repo piloto?</div>
</div>

<p style="margin-top:30px; font-size:0.9em">Resumo em uma linha: <strong>skill é boa quando provada com A/B, curada por humano e tratada como código que precisa de revisão.</strong></p>

<!--
FALA (30s): Fechando, quatro perguntas pra decidir hoje ou na próxima reunião: qual skill testamos primeiro, quem é dono e revisa, qual orçamento aceitamos, e se rodamos a da Cloudflare em um repositório piloto. Resumo: skill boa é aquela que foi provada com A/B, escrita ou curada por gente, e tratada como código que precisa de revisão. Abro pra perguntas.
-->

---

<p class="kicker">Fontes</p>

## Todas as fontes lidas

<div style="font-size:0.58em; line-height:1.55">

**Casos**
- Uber Engineering: <a href="https://www.uber.com/us/en/blog/optimizing-ubers-agent-skills/">uber.com/us/en/blog/optimizing-ubers-agent-skills</a> · InfoQ: <a href="https://www.infoq.com/news/2026/12/uber-agent-skills/">infoq.com/news/2026/12/uber-agent-skills</a>
- Cloudflare: <a href="https://blog.cloudflare.com/new-security-audit-skill/">blog.cloudflare.com/new-security-audit-skill</a> · <a href="https://github.com/cloudflare/security-audit-skill">github.com/cloudflare/security-audit-skill</a>
- JetBrains: <a href="https://blog.jetbrains.com/go/2026/12/09/goland-debugger-skill/">blog.jetbrains.com/go/2026/12/09/goland-debugger-skill</a>

**Formato e testes**
- Especificação aberta: <a href="https://agentskills.io/specification">agentskills.io/specification</a> · Docs Anthropic: <a href="https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview">Agent Skills</a>
- Claude Code: <a href="https://code.claude.com/docs/en/skills">skills</a> · <a href="https://code.claude.com/docs/en/headless">headless</a>
- Análise do método do Uber: <a href="https://rohitghumare.com/blog/measuring-agent-skills/">Rohit Ghumare, 24/11/2026</a>

**Contrapontos**
- SkillsBench: <a href="https://arxiv.org/abs/2602.12670">arxiv.org/abs/2602.12670</a>
- Segurança: <a href="https://arxiv.org/abs/2601.10338">arxiv.org/abs/2601.10338</a> · <a href="https://www.usenix.org/system/files/usenixsecurity26-liu-yi.pdf">USENIX Security 2026 (Liu et al.)</a>

</div>

<p class="fonte">Resumo de 4 slides desta pauta: <a href="https://matbentes.github.io/radar-semanal/2026-12-16/01-agent-skills.html">matbentes.github.io/radar-semanal/2026-12-16/01-agent-skills.html</a></p>

<!--
FALA (15s): Todas as fontes estão aqui e no rodapé de cada slide. O resumo de 4 slides desta pauta, que foi pra liderança, continua no link do rodapé. Se alguém quiser os números originais, o post do Uber é o mais completo.
-->
