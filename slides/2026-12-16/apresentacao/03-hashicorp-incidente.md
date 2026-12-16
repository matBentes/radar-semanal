---
marp: true
theme: radar-apresentacao
paginate: true
footer: "Radar Tech · 16/12/2026 · Incidente na HashiCorp"
title: "Apresentação: Incidente na CI da HashiCorp e no HCP Terraform"
---

<!-- _class: capa -->
<!-- _paginate: false -->
<!-- _footer: "" -->

<p class="tag">Radar Tech · semana de 16/12/2026</p>

# Incidente na HashiCorp: da CI ao Terraform fora do ar

<p>O que aconteceu, o que a gente aprende e o que dá pra fazer na segunda</p>
<p>Apresentação completa · ~6 min</p>

<!--
FALA (20s): Essa é a pauta de segurança da semana. A HashiCorp, dona do Terraform e do Vault, teve a CI invadida e depois tirou o HCP Terraform do ar. Vou mostrar a linha do tempo com o boletim deles, o que isso significou pra quem usa e um checklist curto pra nossa infra.
-->

---

<!-- _class: numero -->

<p class="kicker">O gancho</p>

<span class="huge warn">~133 h</span>
<span class="desc">HCP Terraform e HCP Waypoint fora do ar, de 9/12 a 15/12</span>
<span class="sub">Conta feita com os horários da própria status page: início 9/12 às 11:13, resolvido 15/12 às 00:33 (horário de Nova York).</span>

<p class="fonte">Fonte: <a href="https://status.hashicorp.com/incidents/01M9DS6RZCX399J3JDHHHVJ65W">HashiCorp Status</a></p>

<!--
FALA (25s): Pra dar a escala: o Terraform na nuvem da HashiCorp ficou uns cinco dias e meio fora do ar. Esse número eu calculei com os horários da status page deles, do desligamento em 9/12 até o "resolved" de ontem de madrugada, dia 15. E o detalhe importante: os servidores dos clientes continuaram rodando. O que parou foi a capacidade de mexer na infra.
-->

---

<p class="kicker">Linha do tempo</p>

## Da CI invadida ao serviço suspenso

<div class="tl">
<div class="ev warn"><b>05/12</b><span>Atividade maliciosa detectada na CI da HashiCorp</span></div>
<div class="ev"><b>07/12</b><span>Boletim HCSEC-2026-64 com recomendações aos clientes</span></div>
<div class="ev warn"><b>09/12</b><span>Acesso não autorizado ao HCP Terraform, serviço suspenso</span></div>
<div class="ev"><b>11/12</b><span>"Um pequeno subconjunto de clientes" afetado e avisado</span></div>
<div class="ev"><b>15/12</b><span>Serviço restaurado, com auto-apply desligado em tudo</span></div>
</div>

<p class="fonte">Fonte: <a href="https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844">Boletim HCSEC-2026-64 (HashiCorp)</a></p>

<!--
FALA (35s): A linha do tempo, toda tirada do boletim oficial. Dia 5 eles detectam atividade maliciosa na CI. Dia 7 publicam o boletim com recomendações. Dia 9 vem a segunda notícia: acesso indevido no HCP Terraform, e eles suspendem o serviço. Dia 11 confirmam que um pequeno grupo de clientes foi afetado. E dia 15, de madrugada, o serviço volta, mas com o auto-apply desligado em todos os workspaces, pra cada cliente religar quando quiser.
-->

---

<p class="kicker">O próprio artigo</p>

## A status page de ontem: resolvido, com ressalvas

<div class="print" style="width:640px"><div class="barra">status.hashicorp.com/incidents</div><img src="img/03-hashicorp-incidente/status-topo.png" class="topo" style="height:400px" alt="Print de status.hashicorp.com/incidents"></div>

<p class="fonte">Fonte: <a href="https://status.hashicorp.com/incidents/01M9DS6RZCX399J3JDHHHVJ65W">HashiCorp Status</a>; <a href="https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844">Boletim HCSEC-2026-64 (HashiCorp)</a></p>

<!--
FALA (25s): Esse é o print da status page da HashiCorp, que hoje mostra "Resolved". Repara nas ações que eles pedem pro cliente: o auto-apply foi desligado em todos os workspaces e cada um tem que religar, (e logo abaixo, no mesmo texto, vem a extensão do audit log, que eu mostro daqui a pouco). O boletim completo, com tudo que eu cito, é o HCSEC-2026-64 no fórum deles.
-->

---

<p class="kicker">Evidência · o que foi levado</p>

## Contas-bot do GitHub viraram a porta de entrada

<div class="duo">
<ul class="pts warn">
<li><b>2 contas-bot</b> do GitHub da HashiCorp comprometidas</li>
<li>Segredos tirados de <b>pelo menos 6 repositórios</b>: Vault, Packer e providers de AWS, Google e Azure</li>
<li>HashiCorp: <b>sem evidência</b> de release adulterada nem de chave de assinatura exfiltrada</li>
</ul>
<div>
<p class="quote m">"The stolen credentials reportedly included production and staging release keys, signing service credentials, and GitHub tokens"</p>
<p class="trad">as credenciais roubadas incluiriam chaves de release, credenciais do serviço de assinatura e tokens do GitHub.</p>
</div>
</div>

<p class="fonte">Fonte: <a href="https://www.bleepingcomputer.com/news/security/hashicorp-confirms-terraform-cloud-breach-suspends-services/">BleepingComputer</a>, com a descoberta da Aikido; <a href="https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844">Boletim HCSEC-2026-64 (HashiCorp)</a></p>

<!--
FALA (40s): Como entraram? Segundo a Aikido, que descobriu o ataque, foram duas contas-bot do GitHub da HashiCorp. Com elas o atacante rodou workflows maliciosos e tirou segredos de pelo menos seis repositórios, incluindo Vault, Packer e os providers das três nuvens grandes. A BleepingComputer diz que entre as credenciais estariam chaves de release e de assinatura, e repara no "reportedly", é relato. O outro lado: a HashiCorp diz que verificou as releases e as chaves e não achou adulteração. E uma das medidas que ela anunciou foi tirar todos os bots da organização do GitHub. Isso é o recado pra gente: bot com token é conta de alto privilégio.
-->

---

<p class="kicker">Evidência · o que eles pediram pros clientes</p>

## Lock file, canal oficial, nada de upgrade automático

<div class="print" style="width:860px"><div class="barra">discuss.hashicorp.com · Recommended Precautions</div><img src="img/03-hashicorp-incidente/hcsec-recomendacoes.png" alt="Print de discuss.hashicorp.com · Recommended Precautions"></div>

<p class="fonte">Fonte: <a href="https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844">Boletim HCSEC-2026-64 (HashiCorp)</a> (atualização de 07/12)</p>

<!--
FALA (30s): Essa é a parte que mais importa pra gente, o print das recomendações. Revisar logs com os indicadores de comprometimento que eles publicaram, fixar as dependências do Terraform com o lock file, baixar provider só por canal oficial e, o mais interessante, evitar upgrade automático por um tempo. Nada disso é novidade, é boa prática de supply chain. A diferença é que agora tem um caso real mostrando por quê.
-->

---

<p class="kicker">Mundo real · o impacto</p>

## O app seguiu no ar. O time é que ficou sem mexer

<div class="print" style="width:860px"><div class="barra">cybrsecmedia.com</div><img src="img/03-hashicorp-incidente/cybr-statefiles.png" alt="Print de cybrsecmedia.com"></div>

<ul class="pts" style="margin-top:22px">
<li>Um time contou que reconstruiu <b>8 ambientes e 3.000 recursos</b> em ~12 h, saindo do state hospedado para o S3</li>
</ul>

<p class="fonte">Fonte: <a href="https://www.cybrsecmedia.com/ibms-hashicorp-locks-cloud-customers-out-for-fifth-day-after-breach/">cybrsecmedia</a> (relatos de clientes no fórum da HashiCorp)</p>

<!--
FALA (35s): Aqui é o mundo real. A cybrsecmedia explica bem: os sites dos clientes não caíram, porque servidor rodando continua rodando. O que travou foi o acesso aos state files, o mapa entre o código e a infra. Sem isso não tem deploy, não tem auditoria, e não tem nem como migrar. No fórum, um time contou que reconstruiu oito ambientes e três mil recursos em umas doze horas pra sair do state hospedado e ir pro S3, com import assistido por IA e revisão humana. É relato de cliente, não dado da HashiCorp.
-->

---

<p class="kicker">Mundo real · comunicação</p>

## Silêncio também é incidente

<p class="quote">"'Radio silence' is standard legal containment, but is disastrous for cloud ops"</p>
<p class="trad">silêncio total é a contenção jurídica padrão, mas é desastroso para quem opera nuvem. (David Linthicum)</p>

<div class="nums c2" style="margin-top:34px">
<div class="n warn"><b>50 h 12 min</b><span>até a primeira atualização do boletim depois da suspensão, pela conta da cybrsecmedia</span></div>
<div class="n"><b>28/12</b><span>até quando vai a retenção estendida do audit log (planos Standard e Premium)</span></div>
</div>

<p class="fonte">Fonte: <a href="https://www.thestack.technology/hashicorps-silence-on-prolonged-terraform-outage-has-customers-considering-their-options/">The Stack</a>; <a href="https://www.cybrsecmedia.com/ibms-hashicorp-locks-cloud-customers-out-for-fifth-day-after-breach/">cybrsecmedia</a>; <a href="https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844">Boletim HCSEC-2026-64 (HashiCorp)</a></p>

<!--
FALA (35s): O outro lado da história foi a comunicação. A HashiCorp prometeu atualizações regulares e, pela conta da cybrsecmedia com os horários deles, levou 50 horas pra atualizar o boletim depois de suspender o serviço. O Linthicum resumiu bem no The Stack: silêncio é a contenção jurídica padrão, mas é desastroso pra quem opera. Do lado bom, no retorno eles estenderam o audit log até 28/12 pra quem é Standard ou Premium investigar. Isso é uma janela com data pra quem usa.
-->

---

<p class="kicker">Contrapontos</p>

## O que ainda não está provado

<ul class="pts warn">
<li>A HashiCorp <b>não confirmou</b> se a invasão da CI e a do HCP Terraform são o mesmo ataque</li>
<li>Releases e chaves de assinatura foram <b>verificadas como autênticas</b> pela própria HashiCorp</li>
<li>Terraform e Vault <b>self-hosted não foram afetados</b>; o risco aqui é SaaS e supply chain</li>
<li>Bastidores (quem vetou a comunicação) são <b>relato de terceiros</b>, sem confirmação</li>
</ul>

<p class="fonte">Fonte: <a href="https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844">Boletim HCSEC-2026-64 (HashiCorp)</a>; <a href="https://www.bleepingcomputer.com/news/security/hashicorp-confirms-terraform-cloud-breach-suspends-services/">BleepingComputer</a>; <a href="https://www.techtarget.com/news/hashicorp-takes-hcp-terraform-offline-after-confirmed-intrusion/877029/">TechTarget</a></p>

<!--
FALA (35s): Sendo crítico: tem coisa que não dá pra afirmar. A HashiCorp nunca disse se os dois incidentes estão ligados. Ela verificou as releases e as chaves, então não tem evidência de binário adulterado. Quem roda Terraform ou Vault self-hosted não foi afetado pela invasão do SaaS. E circulou no X que a IBM teria segurado a comunicação, mas isso é relato, não tem confirmação. Então a mensagem não é "Terraform é inseguro", é "fornecedor de infra é dependência crítica".
-->

---

<p class="kicker">Na prática · segunda-feira</p>

## Checklist pra nossa infra

<ol class="check">
<li><span>Lock file commitado e CI em modo só leitura<small>falha se alguém mudar provider sem PR</small></span></li>
<li><span>Upgrade de dependência com espera de alguns dias<small>nada de merge automático no dia do release</small></span></li>
<li><span>Actions de terceiros fixadas por SHA e tokens de bot com escopo mínimo</span></li>
<li><span>Segredo fora do state e plano de saída do state (backup testado)</span></li>
</ol>

<p class="fonte">Fonte: recomendações do <a href="https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844">Boletim HCSEC-2026-64 (HashiCorp)</a> e preparação sugerida pela Aikido via <a href="https://www.techtarget.com/news/hashicorp-takes-hcp-terraform-offline-after-confirmed-intrusion/877029/">TechTarget</a></p>

<!--
FALA (40s): O que dá pra fazer segunda-feira, sem depender de nada. Um: lock file do Terraform commitado e a CI rodando init em modo readonly, então mudança de provider só entra por PR. Dois: upgrade de dependência com uma janela de espera, que é o "evite upgrade automático" deles virando regra. Três: actions de terceiros por SHA e bot com o mínimo de permissão, porque foi bot que abriu a porta. Quatro: segredo fora do state, que a Aikido lista como prioridade, e um backup do state que a gente já testou restaurar.
-->

---

<!-- _class: demo -->

<p class="kicker">Na prática · comandos</p>

## Como fica no repositório

```bash
# trava providers com hash para as plataformas que a CI e o time usam
terraform providers lock -platform=linux_amd64 -platform=darwin_arm64
git add .terraform.lock.hcl

# na CI: falha se o lock file precisar mudar
terraform init -lockfile=readonly

# cópia do state remoto, para ter plano de saída
terraform state pull > backup-$(date +%F).tfstate
```

<p class="small">Exemplo ilustrativo com comandos documentados do Terraform, não rodado aqui. Se usar HCP Terraform: o auto-apply voltou desligado, religar por workspace com consciência.</p>

<p class="fonte">Fonte: <a href="https://developer.hashicorp.com/terraform/language/files/dependency-lock">Terraform: Dependency Lock File</a>; <a href="https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844">Boletim HCSEC-2026-64 (HashiCorp)</a></p>

<!--
FALA (30s): E como isso fica no repo. Três comandos do próprio Terraform: providers lock gera o lock file com os hashes das plataformas que a gente usa; init com lockfile readonly faz a CI falhar se alguém tentar trocar versão por fora; e state pull guarda uma cópia do state remoto. Não rodei isso aqui, é exemplo com comandos da documentação. E pra quem usa o HCP Terraform: o auto-apply voltou desligado, então vale religar workspace por workspace, sabendo o que vai aplicar.
-->

---

<!-- _class: fecho -->

<p class="kicker">Pra levar</p>

## Fornecedor de infra é dependência: trave a versão, tenha um plano de saída e cobre comunicação.

<!--
FALA (15s): Se eu tivesse que resumir numa frase: trata o fornecedor de infra como dependência crítica. Versão travada, saída planejada e, na hora do contrato, cobrar como eles comunicam incidente.
-->

---

<p class="kicker">Fontes</p>

## Fontes lidas

<ul class="fontes">
<li><a href="https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844">Boletim HCSEC-2026-64 (HashiCorp)</a>, atualizado até 15/12</li>
<li><a href="https://status.hashicorp.com/incidents/01M9DS6RZCX399J3JDHHHVJ65W">HashiCorp Status: unauthorized access in HCP Terraform</a></li>
<li><a href="https://www.bleepingcomputer.com/news/security/hashicorp-confirms-terraform-cloud-breach-suspends-services/">BleepingComputer: HashiCorp confirms Terraform cloud breach, suspends services</a></li>
<li><a href="https://www.techtarget.com/news/hashicorp-takes-hcp-terraform-offline-after-confirmed-intrusion/877029/">TechTarget: HashiCorp takes HCP Terraform offline after confirmed intrusion</a></li>
<li><a href="https://www.thestack.technology/hashicorps-silence-on-prolonged-terraform-outage-has-customers-considering-their-options/">The Stack: HashiCorp's silence on prolonged Terraform outage</a></li>
<li><a href="https://www.cybrsecmedia.com/ibms-hashicorp-locks-cloud-customers-out-for-fifth-day-after-breach/">cybrsecmedia: HCP Terraform Outage Hits Day Five</a></li>
<li><a href="https://developer.hashicorp.com/terraform/language/files/dependency-lock">Terraform: Dependency Lock File</a></li>
</ul>

<!--
FALA (10s): As fontes estão todas aqui, com link. O deck fica publicado no site do radar.
-->
