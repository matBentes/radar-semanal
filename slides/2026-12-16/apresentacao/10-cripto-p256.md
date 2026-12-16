---
marp: true
theme: radar-apresentacao
paginate: true
footer: "Radar Tech · semana de 16/12/2026 · P-256 perde a confiança"
title: "Apresentação: P-256 perde a confiança dos navegadores e do Windows"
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
  table.cadeia { display: table; border-collapse: collapse; width: 100%; font-size: 0.72em; margin-top: 22px; }
  table.cadeia th { text-align: left; color: var(--muted); font-weight: 700; text-transform: uppercase; letter-spacing: 0.06em; font-size: 0.8em; border-bottom: 2px solid var(--line); padding: 8px 12px; background: none; }
  table.cadeia td { border-bottom: 1px solid var(--line); padding: 12px 12px; background: none; }
  table.cadeia tr { background: none !important; }
  .tag-bad { color: var(--warn); font-weight: 800; }
  .tag-ok { color: var(--accent); font-weight: 800; }
---

<!-- _class: capa -->
<!-- _paginate: false -->
<!-- _footer: "" -->

<p class="tag">Radar Tech · semana de 16/12/2026</p>

# P-256 perde a confiança. O prazo é fevereiro.

<p>Navegadores e Windows vão rejeitar cadeias com CA P-256. Como checar os nossos certificados em 5 minutos.</p>
<p>~6 min</p>

<!--
FALA (20s): Essa pauta parece notícia de criptógrafo, mas no fim é uma tarefa bem prática com prazo. Em fevereiro e março os navegadores e o Windows deixam de confiar em certificados cuja cadeia tenha uma autoridade com chave P-256. Quero mostrar de onde veio isso, as datas, como checar um site em um comando e o que fazer.
-->

---

<!-- _class: centro -->

<p class="kicker">As datas</p>

## Dois prazos que não dependem de nós

<div class="grid c2" style="margin-top:30px">
<div><span class="huge warn" style="font-size:2.9em">23/02/2027</span><span class="lbl" style="font-size:0.72em">Windows deixa de confiar em CAs P-256</span></div>
<div><span class="huge warn" style="font-size:2.9em">15/03/2027</span><span class="lbl" style="font-size:0.72em">Chrome, Apple e Edge rejeitam cadeias com chave de CA P-256</span></div>
</div>

<p class="fonte">Fonte: <a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare, 11/12/2026</a>, citando os programas de raiz do Chrome e do Windows</p>

<!--
FALA (25s): As duas datas. 23 de fevereiro: o Windows deixa de confiar em CAs P-256. 15 de março: Chrome, Apple e Edge passam a rejeitar qualquer cadeia que tenha uma chave de CA P-256. Isso não é recomendação, é decisão dos programas de raiz. Quem não trocar, quebra.
-->

---

<!-- _class: centro -->

<p class="kicker">Como chegou aqui</p>

## Uma semana que mudou o cronograma

<ul class="limpo">
<li><b>02/12</b> · NSA pede pra acelerar a migração pós-quântica</li>
<li><b>03/12</b> · Chrome anuncia que vai rejeitar CAs P-256 a partir de 15/03</li>
<li><b>05/12</b> · OpenAI e Anthropic confirmam fraquezas na matemática da cripto atual, achadas por IA, sem dizer qual algoritmo</li>
</ul>

<p class="fonte">Fontes: <a href="https://www.securityweek.com/openai-anthropic-confirm-cryptographic-flaws-as-browsers-move-away-from-p-256/">SecurityWeek, 07/12</a> · <a href="https://postquantum.com/security-pqc/256-bit-elliptic-curves-broken/">PostQuantum.com, 07/12</a></p>

<!--
FALA (35s): O contexto em três datas. Dia 2 a NSA mandou acelerar a migração pra criptografia pós-quântica, citando descobertas de empresas de IA. Dia 3 o Chrome anunciou que vai rejeitar CAs com chave P-256. E dia 5 OpenAI e Anthropic confirmaram, numa nota conjunta, que modelos ainda não lançados acharam fraquezas na matemática de parte da cripto que protege a internet. Não disseram qual algoritmo, nem publicaram método. Mas o mercado leu como P-256.
-->

---

<p class="kicker">O artigo</p>

## O guia da Cloudflare, 11/12

<img class="shot" src="img/10-cripto-p256/titulo.png" style="max-height:170px; margin:10px 0 0">

<img class="shot" src="img/10-cripto-p256/urgente.png" style="width:100%; max-height:none; margin-top:22px">

<p class="fonte">Fonte: <a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare: Ahead of the deadline, how Cloudflare is upgrading your domain's cryptography</a></p>

<!--
FALA (35s): O guia mais prático saiu da Cloudflare. O parágrafo mais importante é esse logo no começo: eles vão reemitir os certificados que gerenciam até 15 de janeiro, bem antes do prazo. Se a Cloudflare gerencia o seu certificado, não precisa fazer nada. Mas se você sobe o seu próprio certificado, talvez precise trocar até 23 de fevereiro. Essa é a parte que pode ser com a gente.
-->

---

<!-- _class: centro -->

<p class="kicker">Evidência · as datas no próprio post</p>

## Três datas pra pôr no calendário

<img class="shot" src="img/10-cripto-p256/datas.png" style="width:100%; max-height:none; margin-top:20px">

<p class="fonte">Fonte: <a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare, seção final "important dates"</a></p>

<!--
FALA (25s): No fim do post tem as três datas. 15 de janeiro: tudo que a Cloudflare gerencia já em P-384. 23 de fevereiro: Windows. 15 de março: Chrome, Apple e Edge. Repara no texto do meio: se você gerencia o próprio certificado e ele depende de CA P-256, tem que reemitir até essa data.
-->

---

<!-- _class: centro -->

<p class="kicker">O que acontece se passar do prazo</p>

## Não é aviso. É bloqueio.

> Sites that miss the upgrade deadline will be blocked by the browsers.
> <span class="pt">"Sites que perderem o prazo serão bloqueados pelos navegadores."</span>

<p class="lead" style="margin-top:30px">E o que bloqueia é a chave da <strong>CA</strong> na cadeia. A chave do certificado do site em si pode continuar P-256.</p>

<p class="fonte">Fonte: <a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare</a> ("The browsers only require this for CA keys, not for leaf certificates")</p>

<!--
FALA (30s): E o que acontece se passar: bloqueio. Não é aquele cadeado amarelo, o navegador recusa. Um detalhe que confunde: a regra é sobre a chave das autoridades certificadoras na cadeia, intermediária e raiz. A chave do certificado do próprio site pode continuar P-256; a Cloudflare tá trocando também, mas diz que os navegadores só exigem nas CAs.
-->

---

<!-- _class: centro -->

<p class="kicker">Evidência · a solução é provisória</p>

## P-384 é ponte, não destino

<img class="shot" src="img/10-cripto-p256/p384.png" style="width:100%; max-height:none; margin-top:20px">

<p class="cap">Certificado pós-quântico público ainda não existe em navegador nenhum. A Cloudflare fala em início de 2027.</p>

<p class="fonte">Fonte: <a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare, "PQ the visitor-to-Cloudflare connection"</a></p>

<!--
FALA (25s): Outra coisa importante: trocar pra P-384 não é a solução final. A própria Cloudflare diz: P-384 não é pós-quântico, só tem chave maior e dá mais margem até as CAs pós-quânticas serem aceitas. Hoje nenhum navegador aceita certificado pós-quântico público. Então provavelmente vai ter outra troca em 2027.
-->

---

<p class="kicker">Mundo real</p>

## Muita coisa já se resolve na renovação

<img class="shot" src="img/10-cripto-p256/securityweek.png" style="width:100%; max-height:none; margin-top:20px">

<ul class="limpo" style="margin-top:26px">
<li>Certificado gerenciado (Cloudflare, Let's Encrypt automático): tende a renovar sozinho</li>
<li>O risco tá no que <b>a gente sobe na mão</b>: LB, CDN com certificado próprio, parceiros</li>
</ul>

<p class="fonte">Fontes: <a href="https://www.securityweek.com/openai-anthropic-confirm-cryptographic-flaws-as-browsers-move-away-from-p-256/">SecurityWeek, citando o Google</a> · <a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare</a></p>

<!--
FALA (35s): Pra dar proporção: segundo o Google, citado pelo SecurityWeek, uns oito operadores de CA são afetados e cerca de um quarto dos certificados que o Chrome confia dependiam dessas CAs, mas mais de 99% deles venceriam antes de março de qualquer jeito. Ou seja, quem renova automático tende a sair ileso, desde que a renovação venha numa cadeia nova. O risco real tá no certificado que alguém subiu na mão num load balancer, numa CDN com certificado próprio, ou de parceiro.
-->

---

<p class="kicker">Demo · rodei na box em 16/12</p>

## Qual curva tem a CA de um site?

<pre class="term" style="font-size:0.56em">$ echo | openssl s_client -connect github.com:443 -servername github.com -showcerts \
    | openssl x509 -noout -text   <span class="t-dim"># repetir pra cada certificado da cadeia</span></pre>

<table class="cadeia">
<tr><th>Site</th><th>CA intermediária</th><th>Chave da CA</th></tr>
<tr><td>github.com</td><td>Sectigo Public Server Authentication CA DV E36</td><td class="tag-bad">P-256</td></tr>
<tr><td>www.cloudflare.com</td><td>Google Trust Services WE1</td><td class="tag-bad">P-256</td></tr>
<tr><td>letsencrypt.org</td><td>Let's Encrypt YE1 → ISRG Root YE</td><td class="tag-ok">P-384</td></tr>
<tr><td>www.google.com</td><td>Google Trust Services WR2</td><td class="tag-ok">RSA 2048</td></tr>
</table>

<p class="small" style="margin-top:14px">Foto de hoje. Os grandes têm até fevereiro pra trocar, e a Cloudflare promete os dela até 15/01.</p>

<p class="fonte">Saída real do <code>openssl</code> 3.5.10 na box, 16/12/2026 · método: <a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare</a></p>

<!--
FALA (45s): Rodei isso agora de madrugada. Um comando openssl puxa a cadeia de certificados do site, e o openssl x509 mostra a curva de cada um. Resultado de hoje: o GitHub tá com uma intermediária da Sectigo com chave P-256. O próprio site da Cloudflare ainda tá numa intermediária P-256 do Google, o que bate com o prazo deles de 15 de janeiro. O Let's Encrypt já tá numa cadeia P-384, e o Google numa intermediária RSA. Ninguém aqui tá errado hoje, eles têm até fevereiro; o ponto é que dá pra checar em segundos. A gente pode rodar isso nos nossos domínios.
-->

---

<p class="kicker">Bônus · o transporte já é pós-quântico?</p>

## Isso aqui já dá pra checar também

<pre class="term" style="font-size:0.7em; margin-top:24px"><span class="t-dim">$ openssl s_client -connect www.cloudflare.com:443 -groups X25519MLKEM768 -brief</span>
CONNECTION ESTABLISHED
Protocol version: <span class="t-ok">TLSv1.3</span>
Ciphersuite: TLS_AES_256_GCM_SHA384
Peer certificate: CN=www.cloudflare.com
Signature type: ecdsa_secp256r1_sha256
Verification: OK
<span class="t-hl">Negotiated TLS1.3 group: X25519MLKEM768</span></pre>

<p class="small" style="margin-top:20px">Criptografia pós-quântica no transporte só existe em TLS 1.3. Precisa de OpenSSL 3.5 ou mais novo.</p>

<p class="fonte">Comando do <a href="https://blog.cloudflare.com/pq-your-domain/">post da Cloudflare</a> · saída real na box, 16/12/2026</p>

<!--
FALA (30s): Bônus: a outra metade da história é a criptografia do transporte. Esse comando é do próprio post da Cloudflare. Se aparecer "Negotiated TLS1.3 group: X25519MLKEM768", a conexão tá usando troca de chave pós-quântica. Funcionou no site da Cloudflare. Isso só existe em TLS 1.3, então vale garantir que nenhum serviço nosso tá com TLS 1.3 desligado. No Chrome dá pra ver o mesmo em Inspecionar, aba Security.
-->

---

<!-- _class: centro -->

<p class="kicker">Contraponto</p>

## O que ninguém mostrou ainda

> Everything points to 128-bit security elliptic curves being partially weakened without being broken outright.
> <span class="pt">Nadim Kobeissi, criptógrafo, citado no PostQuantum.com: "enfraquecidas, não quebradas".</span>

<ul class="limpo warn" style="margin-top:26px">
<li>Ninguém publicou método nem recuperou uma chave em teste público</li>
<li>A Cloudflare vende a solução. As datas, porém, são dos programas de raiz</li>
</ul>

<p class="fonte">Fontes: <a href="https://postquantum.com/security-pqc/256-bit-elliptic-curves-broken/">PostQuantum.com, "What Has Not Been Published"</a> · <a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare</a></p>

<!--
FALA (35s): Agora o lado crítico. O ataque em si continua sem método público: ninguém confirmou qual algoritmo, ninguém recuperou uma chave em teste público. O Nadim Kobeissi, criptógrafo aplicado, diz que tudo indica curvas de 128 bits de segurança enfraquecidas, não quebradas, e chama de irresponsável dizer que estão quebradas hoje. E o guia é de uma empresa que vende a solução. Só que nada disso muda a tarefa: as datas vêm dos programas de raiz do Chrome e do Windows, e elas valem com ou sem ataque prático.
-->

---

<!-- _class: centro -->

<p class="kicker">O que dá pra fazer segunda-feira</p>

## Checklist

<ol class="passos">
<li>Listar os certificados que a gente sobe na mão: LB, CDN, ingress, parceiros</li>
<li>Rodar o <code>openssl</code> em cada domínio e olhar a chave das CAs</li>
<li>CA P-256? Reemitir numa cadeia P-384 ou passar pra certificado gerenciado antes de 23/02</li>
<li>Conferir que TLS 1.3 está ligado em tudo</li>
</ol>

<p class="fonte">Fonte: <a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare, checklist do fim do post</a></p>

<!--
FALA (35s): O que dá pra fazer já. Um: listar os certificados que alguém sobe na mão, load balancer, CDN com certificado próprio, ingress, e de parceiros que a gente integra. Dois: rodar o openssl em cada domínio. Três: se tiver CA P-256, reemitir numa cadeia P-384 ou passar pra certificado gerenciado, antes de 23 de fevereiro, que é o prazo do Windows. Quatro: conferir TLS 1.3 ligado. Dá pra fazer o inventário numa tarde.
-->

---

<!-- _class: frase -->
<!-- _paginate: false -->

<p class="kicker">Em uma frase</p>

## O ataque ainda é rumor, o prazo não. O check leva 5 minutos.

<!--
FALA (15s): Resumindo: o ataque ainda é rumor, mas o prazo é real. O check leva cinco minutos, então vale fazer o inventário agora e não em fevereiro.
-->

---

<p class="kicker">Fontes</p>

## Pra ler depois

<ul class="fontes">
<li><a href="https://blog.cloudflare.com/pq-your-domain/">Cloudflare: Ahead of the deadline (11/12, datas e checklist)</a></li>
<li><a href="https://www.securityweek.com/openai-anthropic-confirm-cryptographic-flaws-as-browsers-move-away-from-p-256/">SecurityWeek: OpenAI e Anthropic confirmam falhas; navegadores saem do P-256 (07/12)</a></li>
<li><a href="https://postquantum.com/security-pqc/256-bit-elliptic-curves-broken/">PostQuantum.com: o que se sabe e o que não foi publicado (07/12)</a></li>
<li><a href="https://openai.com/index/joint-statement-recent-advances-cryptography/">OpenAI: nota conjunta com a Anthropic (05/12)</a></li>
<li><a href="https://words.filippo.io/nsa-advisory/">Filippo Valsorda: What to Make of the NSA Advisory</a></li>
<li><a href="https://matbentes.github.io/radar-semanal/2026-12-16/10-cripto-p256.html">Radar Tech: resumo da pauta 10</a></li>
</ul>

<p class="small" style="margin-top:16px">Demos rodadas em 16/12/2026 com OpenSSL 3.5.10 na box, contra sites públicos.</p>

<!--
FALA (10s): Fontes aqui, deck publicado no radar. Perguntas?
-->
