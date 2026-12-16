---
marp: true
theme: radar-apresentacao
paginate: true
lang: pt-BR
title: "P-256 perde a confiança"
---
<!-- _class: capa cor-laranja -->

# P-256 perde a confiança. O prazo é fevereiro.

<p>Navegadores e Windows vão rejeitar cadeias com CA P-256. Dá pra checar os nossos certificados em 5 minutos.</p>

<p class="autor">Mateus Bentes, Radar Tech, 16/12/2026, ~6 min</p>

<!-- FALA (20s): Essa pauta parece notícia de criptógrafo, mas no fim é uma tarefa bem prática com prazo. Em fevereiro e março os navegadores e o Windows deixam de confiar em certificados cuja cadeia tenha uma autoridade com chave P-256. Quero mostrar de onde veio isso, as datas, como checar um site em um comando e o que fazer. -->

---
<!-- _class: numero cor-laranja -->

<div class="n">23/02/2027</div>

<p>o Windows deixa de confiar em CAs com chave P-256. Chrome, Apple e Edge vêm em 15/03.</p>

<p class="apoio">Cloudflare [1]</p>

<!-- FALA (50s): As duas datas. 23 de fevereiro: o Windows deixa de confiar em CAs P-256. 15 de março: Chrome, Apple e Edge passam a rejeitar qualquer cadeia que tenha uma chave de CA P-256. Isso não é recomendação, é decisão dos programas de raiz. Quem não trocar, quebra. O contexto em três datas. Dia 2 a NSA mandou acelerar a migração pra criptografia pós-quântica, citando descobertas de empresas de IA. Dia 3 o Chrome anunciou que vai rejeitar CAs com chave P-256. E dia 5 OpenAI e Anthropic confirmaram, numa nota conjunta, que modelos ainda não lançados acharam fraquezas na matemática de parte da cripto que protege a internet. Não disseram qual algoritmo, nem publicaram método. Mas o mercado leu como P-256. -->

---
<!-- _class: numero cor-laranja -->

<div class="n">1 em 4</div>

<p>dos certificados TLS válidos no Chrome dependiam das CAs afetadas em 2/12. Mais de 99% deles venciam antes de março.</p>

<p class="apoio">Google, citado pelo SecurityWeek [2]</p>

<!-- FALA (35s): Pra dar proporção: segundo o Google, citado pelo SecurityWeek, uns oito operadores de CA são afetados e cerca de um quarto dos certificados que o Chrome confia dependiam dessas CAs, mas mais de 99% deles venceriam antes de março de qualquer jeito. Ou seja, quem renova automático tende a sair ileso, desde que a renovação venha numa cadeia nova. O risco real tá no certificado que alguém subiu na mão num load balancer, numa CDN com certificado próprio, ou de parceiro. -->

---

<!-- _class: cor-laranja -->
## A Cloudflare reemite os dela. O certificado manual é com a gente

<figure><img src="img/10-cripto-p256/urgente.png" alt="Trecho do post da Cloudflare"><figcaption>Cloudflare [1]</figcaption></figure>

<!-- FALA (25s): O guia mais prático saiu da Cloudflare. O parágrafo mais importante é esse logo no começo: eles vão reemitir os certificados que gerenciam até 15 de janeiro, bem antes do prazo. Se a Cloudflare gerencia o seu certificado, não precisa fazer nada. Mas se você sobe o seu próprio certificado, talvez precise trocar até 23 de fevereiro. Essa é a parte que pode ser com a gente. -->

---

<!-- _class: cor-laranja -->
## Três datas pra pôr no calendário

<figure><img src="img/10-cripto-p256/datas.png" alt="Datas importantes no post da Cloudflare"><figcaption>Cloudflare [1]</figcaption></figure>

<!-- FALA (20s): No fim do post tem as três datas. 15 de janeiro: tudo que a Cloudflare gerencia já em P-384. 23 de fevereiro: Windows. 15 de março: Chrome, Apple e Edge. Repara no texto do meio: se você gerencia o próprio certificado e ele depende de CA P-256, tem que reemitir até essa data. -->

---
<!-- _class: citacao cor-laranja -->

<blockquote><p>“Sites that miss the upgrade deadline will be blocked by the browsers.”</p></blockquote>

<p class="trad">Sites que perderem o prazo serão bloqueados pelos navegadores.</p>

<p class="quem">Cloudflare [1]</p>

<!-- FALA (25s): E o que acontece se passar: bloqueio. Não é aquele cadeado amarelo, o navegador recusa. Um detalhe que confunde: a regra é sobre a chave das autoridades certificadoras na cadeia, intermediária e raiz. A chave do certificado do próprio site pode continuar P-256; a Cloudflare tá trocando também, mas diz que os navegadores só exigem nas CAs. -->

---

<!-- _class: cor-laranja -->
## P-384 é ponte, não destino

<figure><img src="img/10-cripto-p256/p384.png" alt="Trecho do post da Cloudflare sobre P-384"><figcaption>Cloudflare [1]</figcaption></figure>

<!-- FALA (20s): Outra coisa importante: trocar pra P-384 não é a solução final. A própria Cloudflare diz: P-384 não é pós-quântico, só tem chave maior e dá mais margem até as CAs pós-quânticas serem aceitas. Hoje nenhum navegador aceita certificado pós-quântico público. Então provavelmente vai ter outra troca em 2027. -->

---
<!-- _class: demo cor-laranja -->

## Rodei: qual curva tem a CA de cada site

<pre class="pequeno">$ echo | openssl s_client -connect github.com:443 -servername github.com -showcerts \
    | openssl x509 -noout -text   <span class="t-dim"># repetir pra cada certificado da cadeia</span></pre>

<table>
<tr><th>Site</th><th>CA intermediária</th><th>Chave da CA</th></tr>
<tr><td>github.com</td><td>Sectigo Public Server Authentication CA DV E36</td><td class="alerta">P-256</td></tr>
<tr><td>www.cloudflare.com</td><td>Google Trust Services WE1</td><td class="alerta">P-256</td></tr>
<tr><td>letsencrypt.org</td><td>Let's Encrypt YE1 → ISRG Root YE</td><td>P-384</td></tr>
<tr><td>www.google.com</td><td>Google Trust Services WR2</td><td>RSA 2048</td></tr>
</table>

<p class="legenda">openssl 3.5.10 na box, madrugada de 16/12/2026.</p>

<!-- FALA (40s): Rodei isso agora de madrugada. Um comando openssl puxa a cadeia de certificados do site, e o openssl x509 mostra a curva de cada um. Resultado de hoje: o GitHub tá com uma intermediária da Sectigo com chave P-256. O próprio site da Cloudflare ainda tá numa intermediária P-256 do Google, o que bate com o prazo deles de 15 de janeiro. O Let's Encrypt já tá numa cadeia P-384, e o Google numa intermediária RSA. Ninguém aqui tá errado hoje, eles têm até fevereiro; o ponto é que dá pra checar em segundos. A gente pode rodar isso nos nossos domínios. -->

---
<!-- _class: demo cor-laranja -->

## O transporte pós-quântico já dá pra checar também

<pre><span class="t-dim">$ openssl s_client -connect www.cloudflare.com:443 -groups X25519MLKEM768 -brief</span>
CONNECTION ESTABLISHED
Protocol version: <span class="t-ok">TLSv1.3</span>
Ciphersuite: TLS_AES_256_GCM_SHA384
Peer certificate: CN=www.cloudflare.com
Signature type: ecdsa_secp256r1_sha256
Verification: OK
<span class="t-hl">Negotiated TLS1.3 group: X25519MLKEM768</span></pre>

<!-- FALA (30s): Bônus: a outra metade da história é a criptografia do transporte. Esse comando é do próprio post da Cloudflare. Se aparecer "Negotiated TLS1.3 group: X25519MLKEM768", a conexão tá usando troca de chave pós-quântica. Funcionou no site da Cloudflare. Isso só existe em TLS 1.3, então vale garantir que nenhum serviço nosso tá com TLS 1.3 desligado. No Chrome dá pra ver o mesmo em Inspecionar, aba Security. -->

---
<!-- _class: citacao cor-laranja -->

<blockquote><p>“Nobody has published a method that reaches a curve in deployed use or recovered such a key in a public test.”</p></blockquote>

<p class="trad">Ninguém publicou um método que alcance uma curva em uso nem recuperou uma chave dessas num teste público.</p>

<p class="quem">PostQuantum.com, 07/12 [3]</p>

<!-- FALA (35s): Agora o lado crítico. O ataque em si continua sem método público: ninguém confirmou qual algoritmo, ninguém recuperou uma chave em teste público. O Nadim Kobeissi, criptógrafo aplicado, diz que tudo indica curvas de 128 bits de segurança enfraquecidas, não quebradas, e chama de irresponsável dizer que estão quebradas hoje. E o guia é de uma empresa que vende a solução. Só que nada disso muda a tarefa: as datas vêm dos programas de raiz do Chrome e do Windows, e elas valem com ou sem ataque prático. -->

---
<!-- _class: frase cor-laranja -->

## O ataque ainda é rumor, o prazo não. O check leva 5 minutos.

<!-- FALA (40s): O que dá pra fazer já. Um: listar os certificados que alguém sobe na mão, load balancer, CDN com certificado próprio, ingress, e de parceiros que a gente integra. Dois: rodar o openssl em cada domínio. Três: se tiver CA P-256, reemitir numa cadeia P-384 ou passar pra certificado gerenciado, antes de 23 de fevereiro, que é o prazo do Windows. Quatro: conferir TLS 1.3 ligado. Dá pra fazer o inventário numa tarde. Resumindo: o ataque ainda é rumor, mas o prazo é real. O check leva cinco minutos, então vale fazer o inventário agora e não em fevereiro. -->

---
<!-- _class: referencias cor-laranja -->

## Referências

1. [Cloudflare: Ahead of the deadline, how Cloudflare is upgrading your domain (11/12)](https://blog.cloudflare.com/pq-your-domain/)
2. [SecurityWeek: OpenAI e Anthropic confirmam falhas; navegadores saem do P-256](https://www.securityweek.com/openai-anthropic-confirm-cryptographic-flaws-as-browsers-move-away-from-p-256/)
3. [PostQuantum.com: o que se sabe e o que não foi publicado (07/12)](https://postquantum.com/security-pqc/256-bit-elliptic-curves-broken/)
4. [OpenAI: nota conjunta com a Anthropic (05/12)](https://openai.com/index/joint-statement-recent-advances-cryptography/)
5. [Filippo Valsorda: What to Make of the NSA Advisory](https://words.filippo.io/nsa-advisory/)
6. [Radar Tech: resumo da pauta 10](https://matbentes.github.io/radar-semanal/2026-12-16/10-cripto-p256.html)

<!-- FALA (10s): Fontes aqui, deck publicado no radar. Perguntas? -->
