---
marp: true
theme: radar-apresentacao
paginate: true
footer: "Radar Tech · semana de 16/12/2026 · orjson sem correção"
title: "Apresentação: orjson, falhas críticas sem correção do mantenedor"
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

# orjson: falha crítica, sem correção do mantenedor

<p>Trail of Bits e OpenAI acharam, cada uma por conta. O que muda pra quem tem Python em produção.</p>
<p>~6 min</p>

<!--
FALA (20s): Essa é de segurança e é bem concreta. O orjson, uma biblioteca de JSON pra Python muito usada, tem falhas críticas e não tem versão corrigida, porque o mantenedor não respondeu. Quero mostrar o que foi achado, quem é afetado, como a gente checa em minutos e o que fazer.
-->

---

<!-- _class: centro -->

<p class="kicker">Por que importa</p>

## Tá em muito mais lugar do que parece

<div class="grid c3" style="margin-top:30px">
<div><span class="huge" style="font-size:3.6em">~8 mi</span><span class="lbl" style="font-size:0.7em">downloads por dia</span></div>
<div><span class="huge" style="font-size:3.6em">3 mil</span><span class="lbl" style="font-size:0.7em">pacotes dependem direto</span></div>
<div><span class="huge warn" style="font-size:3.6em">17 mil</span><span class="lbl" style="font-size:0.7em">dependem indiretamente, ou seja, sem você ter escolhido</span></div>
</div>

<p class="fonte">Fonte: <a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">Trail of Bits, 10/12/2026</a></p>

<!--
FALA (30s): Os números são da Trail of Bits: uns 8 milhões de downloads por dia, 3 mil pacotes dependem direto e 17 mil indiretamente. Esse 17 mil é o que pega: você pode nunca ter escrito import orjson e mesmo assim ter ele rodando, porque alguma lib que você usa puxou.
-->

---

<!-- _class: centro -->

<p class="kicker">O artigo</p>

## Trail of Bits + OpenAI, 10/12

<img class="shot" src="img/09-orjson-vulnerabilidades/titulo.png" style="width:100%; max-height:none">

<p class="cap">"There is no patched upstream release of orjson." · não existe versão corrigida</p>

<p class="fonte">Fonte: <a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">Trail of Bits: Unpatched critical vulnerabilities in orjson</a></p>

<!--
FALA (30s): Esse é o post. Assinado por dois pesquisadores da Trail of Bits e um da OpenAI. O resumo tá no primeiro parágrafo: serializar dado não confiável pode dar execução de código, e ler JSON não confiável pode deixar o atacante alterar o que a aplicação lê. Os dois times demonstraram execução de código nos testes. E a frase-chave: não existe versão corrigida.
-->

---

<!-- _class: centro -->

<p class="kicker">O que foi achado</p>

## Duas portas de entrada

<div class="grid c2" style="margin-top:26px">
<div class="card warn" style="font-size:0.85em"><h4>Ao gerar JSON</h4>Serializar dado não confiável pode permitir <b>execução de código</b>.</div>
<div class="card warn" style="font-size:0.85em"><h4>Ao ler JSON</h4>Um cache de chaves com hash fraco deixa o atacante <b>forjar ou reescrever</b> o que a aplicação lê.</div>
</div>

<p class="small" style="margin-top:26px">Afetadas: 3.13.0, todas as 3.12.x e 3.11.x e pelo menos até a 3.10.6 (jul/2024). Não adianta fazer downgrade.</p>

<p class="fonte">Fonte: <a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">Trail of Bits</a> · CVEs: CVE-2026-111182, -111186 e -111189 (OpenAI) e CVE-2026-120505 e -120506 (CERT)</p>

<!--
FALA (35s): São duas portas. Uma quando você gera JSON a partir de dado que veio de fora: dá pra chegar em execução de código. A outra quando você lê JSON: tem um cache de chaves, uma otimização de performance, com um hash fraco, e dá pra provocar colisão e fazer a aplicação ler uma chave diferente da que foi enviada. Versões afetadas: a atual, 3.13, e pra trás até pelo menos a 3.10.6, de julho de 2024. Então voltar versão não resolve. Tem cinco CVEs: três atribuídos pela OpenAI e dois pelo CERT.
-->

---

<!-- _class: centro -->

<p class="kicker">Evidência · código do próprio post</p>

## Uma chave qualquer vira <code>admin: True</code>

<img class="shot" src="img/09-orjson-vulnerabilidades/jwt.png" style="width:100%; max-height:none; margin-top:24px">

<p class="cap">Uma requisição anterior deixa "admin" no cache do worker. A próxima, de outro usuário, manda uma chave sem relação e o orjson lê como admin.</p>

<p class="fonte">Fonte: <a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">Trail of Bits, seção "What we demonstrated"</a> (o post também mostra um JWT válido virando admin)</p>

<!--
FALA (40s): Esse é o exemplo que eu acho mais assustador, copiado do post. Uma requisição coloca a chave admin no cache do worker. Depois, uma requisição de outra pessoa manda uma chave que não tem nada a ver, e o orjson devolve admin igual a True. O cache persiste entre requisições, então um atacante consegue mexer no que é lido nas requisições de usuários inocentes. No post tem outro exemplo com JWT: o token é válido, assinado certinho, o json padrão lê admin false e o orjson lê admin true. Isso é escalada de privilégio numa API comum.
-->

---

<!-- _class: centro -->

<p class="kicker">Como chegou aqui</p>

## 4 meses tentando falar com o mantenedor

<div class="flow" style="margin-top:34px">
<div class="step"><b>25/07</b>Trail of Bits acha a falha</div>
<div class="arrow">→</div>
<div class="step"><b>06/08</b>Primeiro contato com o mantenedor</div>
<div class="arrow">→</div>
<div class="step"><b>ago e out</b>Saem a 3.12.0 e a 3.13.0, sem correção</div>
<div class="arrow">→</div>
<div class="step"><b>17/11</b>Prazo acaba sem resposta</div>
<div class="arrow">→</div>
<div class="step hl"><b>10/12</b>Divulgação pública</div>
</div>

<p class="small" style="margin-top:30px">No meio: OpenAI acha de forma independente (19/08), a PSF tenta contato várias vezes e o CERT também não consegue falar com ele.</p>

<p class="fonte">Fonte: <a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">Trail of Bits, "Appendix: Disclosure timeline"</a></p>

<!--
FALA (30s): A linha do tempo tá no apêndice do post. A Trail of Bits achou em julho e escreveu pro mantenedor em agosto. Nesse meio tempo saíram duas versões novas, a 3.12 e a 3.13, sem correção. A OpenAI achou as mesmas coisas por conta própria, a Python Software Foundation tentou contato várias vezes, o CERT também. O prazo de 17 de novembro passou e eles publicaram dia 10.
-->

---

<!-- _class: centro -->

<p class="kicker">Mundo real</p>

## "É só JSON" é o erro

> It’s tempting to think “it’s JSON, how bad could it be” [...] Do not make that mistake!
> <span class="pt">William Woodruff, no fórum do Python.org: sistemas que aceitam JSON arbitrário, como APIs REST, "quase certamente" estão vulneráveis de alguma forma.</span>

<ul class="limpo" style="margin-top:30px">
<li>Dependentes citados: vLLM, AutoGPT, Streamlit, DSPy</li>
<li>Ou seja, muita stack de IA em Python herda isso</li>
</ul>

<p class="fonte">Fontes: <a href="https://discuss.python.org/t/critical-unpatched-vulnerabilities-in-orjson/110563">Discussions on Python.org</a> · <a href="https://simonwillison.net/2026/Dec/11/unpatched-critical-vulnerabilities-in-orjson/">Simon Willison, 11/12</a></p>

<!--
FALA (35s): A reação mais útil veio do William Woodruff, no fórum do Python. Ele diz: dá vontade de pensar "é JSON, quão ruim pode ser?", não caiam nessa. Sistema que aceita JSON arbitrário, tipo API REST, quase certamente tá vulnerável de alguma forma. E o Simon Willison listou dependentes conhecidos: vLLM, AutoGPT, Streamlit, DSPy. Ou seja, se a gente tem serviço de IA em Python, vale olhar.
-->

---

<style scoped>pre.term { font-size: 0.6em; }</style>

<p class="kicker">Demo · rodei na box em 16/12</p>

## Quem puxa o orjson no meu projeto?

<div class="grid c2" style="grid-template-columns: 1fr 1fr; align-items:start; margin-top:8px">
<pre class="term"><span class="t-dim"># projeto de teste com langsmith 0.16.0</span>
<span class="t-dim">$ uv tree --frozen --invert --package orjson</span>
<span class="t-hl">orjson v3.13.0</span>
└── langsmith v0.16.0
    └── demo-api v0.1.0
<span> </span>
<span class="t-dim">$ python -m pip show orjson</span>
Name: orjson
Version: <span class="t-bad">3.13.0</span>
Required-by: <span class="t-hl">langsmith</span></pre>
<pre class="term"><span class="t-dim"># metadados no PyPI (requires_dist)</span>
langsmith 0.16.10  <span class="t-bad">orjson&gt;=3.9.14</span>
langsmith 0.16.11  <span class="t-ok">meteorjson&gt;=3.13.0</span>
                   <span class="t-dim">publicada 10/12</span>
dspy 3.5.0         <span class="t-bad">orjson&gt;=3.9.0</span>
streamlit 1.68.0   <span class="t-dim">orjson só nos extras</span>
                   <span class="t-dim">charts e performance</span></pre>
</div>

<p class="small" style="margin-top:18px">Nunca escrevi <code>import orjson</code> e ele veio. Atualizar o pacote pai às vezes já resolve.</p>

<p class="fonte">Comandos do <a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">post da Trail of Bits</a> · metadados: <a href="https://pypi.org/project/langsmith/">PyPI langsmith</a>, <a href="https://pypi.org/project/dspy/">PyPI dspy</a>, <a href="https://pypi.org/project/streamlit/">PyPI streamlit</a></p>

<!--
FALA (45s): Rodei isso de verdade. Criei um projeto vazio que só depende do langsmith, o cliente da LangChain, numa versão de antes da divulgação. Nunca escrevi import orjson. O uv tree invertido mostra: orjson 3.13 entra pelo langsmith. O pip show dá a mesma resposta no campo Required-by. Do lado direito, olhei os metadados no PyPI: o langsmith trocou orjson por meteorjson na 0.16.11, publicada no mesmo dia da divulgação. O dspy 3.5 ainda declara orjson. O streamlit só puxa nos extras. Então o primeiro passo muitas vezes é só atualizar a lib que puxa.
-->

---

<!-- _class: centro -->

<p class="kicker">O que fazer, segundo o post</p>

## Três saídas, nenhuma de graça

<div class="grid c3" style="margin-top:26px">
<div class="card" style="font-size:0.8em"><h4>json da stdlib</h4>Maduro e sem essas falhas. O orjson é <b>~10x mais rápido</b> que ele.</div>
<div class="card" style="font-size:0.8em"><h4>jiter (Pydantic)</h4>Parser rápido, direto ou via Pydantic. Sem os tipos NumPy do orjson.</div>
<div class="card soft" style="font-size:0.8em"><h4>meteorjson</h4>Fork temporário da Trail of Bits, mesma API do orjson 3.13. Correções até <b>31/05/2027</b>.</div>
</div>

<p class="small" style="margin-top:24px">Dependência transitiva sem versão nova: shim <code>meteorjson[orjson]</code> + <code>exclude-dependencies = ["orjson"]</code> no uv.</p>

<p class="fonte">Fonte: <a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">Trail of Bits, "What meteorjson changes" e "Checking for transitive dependencies"</a></p>

<!--
FALA (35s): O post dá três saídas. O json da biblioteca padrão é maduro e não tem essas falhas, mas o orjson é umas 10 vezes mais rápido que ele. O jiter, do Pydantic, é rápido mas não tem o suporte a tipos do NumPy. E o meteorjson é um fork temporário da própria Trail of Bits, mesma API, com correção de segurança prometida até 31 de maio de 2027. Se a dependência é transitiva e o pacote pai não atualizou, tem um shim que redireciona o import e uma opção do uv pra excluir o orjson da resolução.
-->

---

<!-- _class: centro -->

<p class="kicker">Contraponto</p>

## Onde eu ficaria com o pé atrás

<ul class="limpo warn">
<li>Quem recomenda o fork é quem criou o fork. A OpenAI achou as falhas sozinha e o CERT deu CVEs próprios, mas o interesse existe</li>
<li>meteorjson é outra dependência, com prazo: depois de 31/05/2027 não há garantia</li>
<li>Mantenedor voluntário: no fórum, há quem lembre que entrada não confiável é responsabilidade de quem expõe a API</li>
</ul>

<p class="fonte">Fontes: <a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">Trail of Bits</a> · <a href="https://discuss.python.org/t/critical-unpatched-vulnerabilities-in-orjson/110563">Python.org (comentários de 11 e 14/12)</a></p>

<!--
FALA (40s): O lado crítico. Primeiro: quem recomenda migrar pro meteorjson é a empresa que criou o meteorjson. Isso não invalida nada, porque a OpenAI achou de forma independente e o CERT atribuiu CVEs, mas vale ter em mente. Segundo: trocar pro fork é adicionar outra dependência, com data pra acabar. Eles mesmos dizem pra planejar sair antes de maio de 2027. Terceiro: no fórum teve um mantenedor voluntário lembrando que, se você expõe uma interface pra entrada maliciosa, a responsabilidade é sua também. Eu concordo em parte: o README do orjson fala em proteções de entrada, então muita gente assumiu que era seguro.
-->

---

<!-- _class: centro -->

<p class="kicker">O que dá pra fazer segunda-feira</p>

## Checklist

<ol class="passos">
<li>Rodar <code>uv tree --invert --package orjson</code> ou <code>pip show orjson</code> em todo repo Python</li>
<li>Priorizar quem recebe JSON de fora: APIs, webhooks, filas</li>
<li>Uso direto: trocar por <code>json</code> ou <code>jiter</code>. Transitivo: atualizar o pai, senão shim</li>
<li>Se for de meteorjson: fixar versão e já marcar a saída antes de 31/05/2027</li>
</ol>

<p class="fonte">Fonte: <a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">Trail of Bits</a> · <a href="https://discuss.python.org/t/critical-unpatched-vulnerabilities-in-orjson/110563">Python.org</a></p>

<!--
FALA (35s): O que dá pra fazer já. Um: rodar o uv tree ou o pip show em todo repositório Python nosso, dá até pra virar um passo no CI. Dois: priorizar o que recebe JSON de fora, API, webhook, fila. Três: onde a gente usa direto, trocar por json ou jiter; onde é transitivo, atualizar o pacote pai, e se não tiver versão nova, usar o shim. Quatro: se escolher o meteorjson, fixar a versão e já criar o lembrete pra sair antes de maio de 2027.
-->

---

<!-- _class: frase -->
<!-- _paginate: false -->

<p class="kicker">Em uma frase</p>

## JSON que vem de fora é entrada não confiável. Saiba quem está lendo ele por você.

<!--
FALA (15s): Resumindo: JSON que vem de fora é entrada não confiável, e a gente precisa saber qual biblioteca tá lendo ele, inclusive as que vieram de carona.
-->

---

<p class="kicker">Fontes</p>

## Pra ler depois

<ul class="fontes">
<li><a href="https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/">Trail of Bits: Unpatched critical vulnerabilities in orjson (10/12)</a></li>
<li><a href="https://discuss.python.org/t/critical-unpatched-vulnerabilities-in-orjson/110563">Discussions on Python.org: Critical unpatched vulnerabilities in orjson</a></li>
<li><a href="https://simonwillison.net/2026/Dec/11/unpatched-critical-vulnerabilities-in-orjson/">Simon Willison: comentário e dependentes (11/12)</a></li>
<li><a href="https://openwall.com/lists/oss-security/2026/12/11/1">oss-security: Unpatched vulnerabilities in orjson</a></li>
<li><a href="https://www.cve.org/CVERecord?id=CVE-2026-111186">CVE-2026-111186 (CNA: OpenAI)</a></li>
<li><a href="https://matbentes.github.io/radar-semanal/2026-12-16/09-orjson-vulnerabilidades.html">Radar Tech: resumo da pauta 9</a></li>
</ul>

<p class="small" style="margin-top:16px">Demo rodada em 16/12/2026 com uv 0.13.8 num projeto de teste. Metadados consultados na API do PyPI no mesmo dia.</p>

<!--
FALA (10s): Fontes aqui, deck publicado no radar. Perguntas?
-->
