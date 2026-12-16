---
marp: true
theme: radar-apresentacao
paginate: true
lang: pt-BR
title: "orjson: falha crítica sem correção do mantenedor"
---
<!-- _class: capa cor-magenta -->

# orjson: falha crítica, sem correção do mantenedor

<p>Trail of Bits e OpenAI acharam cada uma por conta. O que muda pra quem tem Python em produção.</p>

<p class="autor">Mateus Bentes, Radar Tech, 16/12/2026, ~6 min</p>

<!-- FALA (20s): Essa é de segurança e é bem concreta. O orjson, uma biblioteca de JSON pra Python muito usada, tem falhas críticas e não tem versão corrigida, porque o mantenedor não respondeu. Quero mostrar o que foi achado, quem é afetado, como a gente checa em minutos e o que fazer. -->

---
<!-- _class: numero cor-magenta -->

<div class="n">17 mil</div>

<p>pacotes dependem do orjson de forma indireta, sem ninguém ter escolhido ele</p>

<p class="apoio">~8 milhões de downloads por dia e 3 mil dependentes diretos [1]</p>

<!-- FALA (20s): Os números são da Trail of Bits: uns 8 milhões de downloads por dia, 3 mil pacotes dependem direto e 17 mil indiretamente. Esse 17 mil é o que pega: você pode nunca ter escrito import orjson e mesmo assim ter ele rodando, porque alguma lib que você usa puxou. -->

---

<!-- _class: cor-magenta -->
## Não existe versão corrigida, e voltar de versão não resolve

<figure><img src="img/09-orjson-vulnerabilidades/titulo.png" alt="Título e resumo do post da Trail of Bits"><figcaption>Trail of Bits [1]</figcaption></figure>

<!-- FALA (85s): Esse é o post. Assinado por dois pesquisadores da Trail of Bits e um da OpenAI. O resumo tá no primeiro parágrafo: serializar dado não confiável pode dar execução de código, e ler JSON não confiável pode deixar o atacante alterar o que a aplicação lê. Os dois times demonstraram execução de código nos testes. E a frase-chave: não existe versão corrigida. São duas portas. Uma quando você gera JSON a partir de dado que veio de fora: dá pra chegar em execução de código. A outra quando você lê JSON: tem um cache de chaves, uma otimização de performance, com um hash fraco, e dá pra provocar colisão e fazer a aplicação ler uma chave diferente da que foi enviada. Versões afetadas: a atual, 3.13, e pra trás até pelo menos a 3.10.6, de julho de 2024. Então voltar versão não resolve. Tem cinco CVEs: três atribuídos pela OpenAI e dois pelo CERT. A linha do tempo tá no apêndice do post. A Trail of Bits achou em julho e escreveu pro mantenedor em agosto. Nesse meio tempo saíram duas versões novas, a 3.12 e a 3.13, sem correção. A OpenAI achou as mesmas coisas por conta própria, a Python Software Foundation tentou contato várias vezes, o CERT também. O prazo de 17 de novembro passou e eles publicaram dia 10. -->

---

<!-- _class: cor-magenta -->
## Uma chave sem relação vira admin: True no pedido de outra pessoa

<figure class="borda-0 escuro"><img src="img/09-orjson-vulnerabilidades/jwt.png" alt="Exemplo de JWT do post da Trail of Bits"><figcaption>Trail of Bits [1]</figcaption></figure>

<!-- FALA (40s): Esse é o exemplo que eu acho mais assustador, copiado do post. Uma requisição coloca a chave admin no cache do worker. Depois, uma requisição de outra pessoa manda uma chave que não tem nada a ver, e o orjson devolve admin igual a True. O cache persiste entre requisições, então um atacante consegue mexer no que é lido nas requisições de usuários inocentes. No post tem outro exemplo com JWT: o token é válido, assinado certinho, o json padrão lê admin false e o orjson lê admin true. Isso é escalada de privilégio numa API comum. -->

---
<!-- _class: citacao cor-magenta -->

<blockquote><p>“It’s tempting to think “it’s JSON, how bad could it be” [...] Do not make that mistake!”</p></blockquote>

<p class="trad">Dá vontade de pensar “é JSON, quão ruim pode ser” [...] Não cometa esse erro!</p>

<p class="quem">William Woodruff, no fórum do Python.org [2]</p>

<!-- FALA (25s): A reação mais útil veio do William Woodruff, no fórum do Python. Ele diz: dá vontade de pensar "é JSON, quão ruim pode ser?", não caiam nessa. Sistema que aceita JSON arbitrário, tipo API REST, quase certamente tá vulnerável de alguma forma. E o Simon Willison listou dependentes conhecidos: vLLM, AutoGPT, Streamlit, DSPy. Ou seja, se a gente tem serviço de IA em Python, vale olhar. -->

---
<!-- _class: demo cor-magenta -->

## Rodei: nunca escrevi import orjson, e ele veio

<div class="lado codigo">

<pre><span class="t-dim"># projeto de teste com langsmith 0.16.0</span>
<span class="t-dim">$ uv tree --frozen --invert --package orjson</span>
<span class="t-hl">orjson v3.13.0</span>
└── langsmith v0.16.0
    └── demo-api v0.1.0
<span> </span>
<span class="t-dim">$ python -m pip show orjson</span>
Name: orjson
Version: <span class="t-bad">3.13.0</span>
Required-by: <span class="t-hl">langsmith</span></pre>

<pre><span class="t-dim"># metadados no PyPI (requires_dist)</span>
langsmith 0.16.10  <span class="t-bad">orjson&gt;=3.9.14</span>
langsmith 0.16.11  <span class="t-ok">meteorjson&gt;=3.13.0</span>
                   <span class="t-dim">publicada 10/12</span>
dspy 3.5.0         <span class="t-bad">orjson&gt;=3.9.0</span>
streamlit 1.68.0   <span class="t-dim">orjson só nos extras</span>
                   <span class="t-dim">charts e performance</span></pre>

</div>

<p class="legenda">uv 0.13.8 na box, 16/12/2026. Metadados do PyPI [6] [7] [8].</p>

<!-- FALA (40s): Rodei isso de verdade. Criei um projeto vazio que só depende do langsmith, o cliente da LangChain, numa versão de antes da divulgação. Nunca escrevi import orjson. O uv tree invertido mostra: orjson 3.13 entra pelo langsmith. O pip show dá a mesma resposta no campo Required-by. Do lado direito, olhei os metadados no PyPI: o langsmith trocou orjson por meteorjson na 0.16.11, publicada no mesmo dia da divulgação. O dspy 3.5 ainda declara orjson. O streamlit só puxa nos extras. Então o primeiro passo muitas vezes é só atualizar a lib que puxa. -->

---
<!-- _class: demo cor-magenta -->

## Três saídas, nenhuma de graça

| Saída | Ganha | Perde |
|---|---|---|
| `json` da stdlib | maduro, sem essas falhas | o orjson é ~10x mais rápido |
| `jiter` (Pydantic) | parser rápido | sem os tipos do NumPy |
| `meteorjson` | fork da Trail of Bits, mesma API | correções só até 31/05/2027 |

<!-- FALA (35s): O post dá três saídas. O json da biblioteca padrão é maduro e não tem essas falhas, mas o orjson é umas 10 vezes mais rápido que ele. O jiter, do Pydantic, é rápido mas não tem o suporte a tipos do NumPy. E o meteorjson é um fork temporário da própria Trail of Bits, mesma API, com correção de segurança prometida até 31 de maio de 2027. Se a dependência é transitiva e o pacote pai não atualizou, tem um shim que redireciona o import e uma opção do uv pra excluir o orjson da resolução. -->

---
<!-- _class: frase cor-magenta -->

## JSON que vem de fora é entrada não confiável. Saiba quem lê ele por você.

<!-- FALA (85s): O lado crítico. Primeiro: quem recomenda migrar pro meteorjson é a empresa que criou o meteorjson. Isso não invalida nada, porque a OpenAI achou de forma independente e o CERT atribuiu CVEs, mas vale ter em mente. Segundo: trocar pro fork é adicionar outra dependência, com data pra acabar. Eles mesmos dizem pra planejar sair antes de maio de 2027. Terceiro: no fórum teve um mantenedor voluntário lembrando que, se você expõe uma interface pra entrada maliciosa, a responsabilidade é sua também. Eu concordo em parte: o README do orjson fala em proteções de entrada, então muita gente assumiu que era seguro. O que dá pra fazer já. Um: rodar o uv tree ou o pip show em todo repositório Python nosso, dá até pra virar um passo no CI. Dois: priorizar o que recebe JSON de fora, API, webhook, fila. Três: onde a gente usa direto, trocar por json ou jiter; onde é transitivo, atualizar o pacote pai, e se não tiver versão nova, usar o shim. Quatro: se escolher o meteorjson, fixar a versão e já criar o lembrete pra sair antes de maio de 2027. Resumindo: JSON que vem de fora é entrada não confiável, e a gente precisa saber qual biblioteca tá lendo ele, inclusive as que vieram de carona. -->

---
<!-- _class: referencias cor-magenta -->

## Referências

1. [Trail of Bits: Unpatched critical vulnerabilities in orjson (10/12)](https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/)
2. [Discussions on Python.org: Critical unpatched vulnerabilities in orjson](https://discuss.python.org/t/critical-unpatched-vulnerabilities-in-orjson/110563)
3. [Simon Willison: comentário e dependentes (11/12)](https://simonwillison.net/2026/Dec/11/unpatched-critical-vulnerabilities-in-orjson/)
4. [oss-security: Unpatched vulnerabilities in orjson](https://openwall.com/lists/oss-security/2026/12/11/1)
5. [CVE-2026-111186 (CNA: OpenAI)](https://www.cve.org/CVERecord?id=CVE-2026-111186)
6. [PyPI: langsmith](https://pypi.org/project/langsmith/)
7. [PyPI: dspy](https://pypi.org/project/dspy/)
8. [PyPI: streamlit](https://pypi.org/project/streamlit/)
9. [Radar Tech: resumo da pauta 9](https://matbentes.github.io/radar-semanal/2026-12-16/09-orjson-vulnerabilidades.html)

<!-- FALA (10s): Fontes aqui, deck publicado no radar. Perguntas? -->
