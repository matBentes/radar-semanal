---
marp: true
theme: radar-apresentacao
paginate: true
lang: pt-BR
title: "Incidente na HashiCorp"
---
<!-- _class: capa cor-vermelho -->

# Incidente na HashiCorp: da CI ao Terraform fora do ar

<p>O que aconteceu entre 5 e 15/12, e o que muda na nossa infra</p>

<p class="autor">Mateus Bentes, Radar Tech, 16/12/2026, ~6 min</p>

<!-- FALA (20s): Essa é a pauta de segurança da semana. A HashiCorp, dona do Terraform e do Vault, teve a CI invadida e depois tirou o HCP Terraform do ar. Vou mostrar a linha do tempo com o boletim deles, o que isso significou pra quem usa e um checklist curto pra nossa infra. -->

---
<!-- _class: numero cor-vermelho -->

<div class="n">~133 h</div>

<p>com o HCP Terraform suspenso, de 9 a 15/12. Voltou com o auto-apply desligado em todos os workspaces.</p>

<p class="apoio">Conta feita com os horários da status page [2]</p>

<!-- FALA (55s): Pra dar a escala: o Terraform na nuvem da HashiCorp ficou uns cinco dias e meio fora do ar. Esse número eu calculei com os horários da status page deles, do desligamento em 9/12 até o "resolved" de ontem de madrugada, dia 15. E o detalhe importante: os servidores dos clientes continuaram rodando. O que parou foi a capacidade de mexer na infra. A linha do tempo, toda tirada do boletim oficial. Dia 5 eles detectam atividade maliciosa na CI. Dia 7 publicam o boletim com recomendações. Dia 9 vem a segunda notícia: acesso indevido no HCP Terraform, e eles suspendem o serviço. Dia 11 confirmam que um pequeno grupo de clientes foi afetado. E dia 15, de madrugada, o serviço volta, mas com o auto-apply desligado em todos os workspaces, pra cada cliente religar quando quiser. -->

---

<!-- _class: cor-vermelho -->
## A porta de entrada foram duas contas-bot do GitHub

<figure><img src="img/03-hashicorp-incidente/bleep-contas-bot.png" alt="Trecho da BleepingComputer sobre as contas-bot"><figcaption>BleepingComputer [3]</figcaption></figure>

<!-- FALA (45s): Como entraram? Segundo a Aikido, que descobriu o ataque, foram duas contas-bot do GitHub da HashiCorp. Com elas o atacante rodou workflows maliciosos e tirou segredos de pelo menos seis repositórios, incluindo Vault, Packer e os providers das três nuvens grandes. A BleepingComputer diz que entre as credenciais estariam chaves de release e de assinatura, e repara no "reportedly", é relato. O outro lado: a HashiCorp diz que verificou as releases e as chaves e não achou adulteração. E uma das medidas que ela anunciou foi tirar todos os bots da organização do GitHub. Isso é o recado pra gente: bot com token é conta de alto privilégio. -->

---

<!-- _class: cor-vermelho -->
## Lock file, canal oficial e nada de upgrade automático

<figure><img src="img/03-hashicorp-incidente/hcsec-recomendacoes.png" alt="Recomendações do boletim HCSEC-2026-64"><figcaption>Boletim HCSEC-2026-64 [1]</figcaption></figure>

<!-- FALA (30s): Essa é a parte que mais importa pra gente, o print das recomendações. Revisar logs com os indicadores de comprometimento que eles publicaram, fixar as dependências do Terraform com o lock file, baixar provider só por canal oficial e, o mais interessante, evitar upgrade automático por um tempo. Nada disso é novidade, é boa prática de supply chain. A diferença é que agora tem um caso real mostrando por quê. -->

---

<!-- _class: cor-vermelho -->
## O site do cliente ficou no ar. A infra ficou congelada

<figure><img src="img/03-hashicorp-incidente/cybr-statefiles.png" alt="Trecho da cybrsecmedia sobre state files"><figcaption>cybrsecmedia [6]</figcaption></figure>

<!-- FALA (35s): Aqui é o mundo real. A cybrsecmedia explica bem: os sites dos clientes não caíram, porque servidor rodando continua rodando. O que travou foi o acesso aos state files, o mapa entre o código e a infra. Sem isso não tem deploy, não tem auditoria, e não tem nem como migrar. No fórum, um time contou que reconstruiu oito ambientes e três mil recursos em umas doze horas pra sair do state hospedado e ir pro S3, com import assistido por IA e revisão humana. É relato de cliente, não dado da HashiCorp. -->

---

<!-- _class: cor-vermelho -->
## O silêncio pesou tanto quanto a invasão

<figure class="escuro"><img src="img/03-hashicorp-incidente/thestack-linthicum.png" alt="Trecho do The Stack com a fala de David Linthicum"><figcaption>The Stack [5]</figcaption></figure>

<!-- FALA (35s): O outro lado da história foi a comunicação. A HashiCorp prometeu atualizações regulares e, pela conta da cybrsecmedia com os horários deles, levou 50 horas pra atualizar o boletim depois de suspender o serviço. O Linthicum resumiu bem no The Stack: silêncio é a contenção jurídica padrão, mas é desastroso pra quem opera. Do lado bom, no retorno eles estenderam o audit log até 28/12 pra quem é Standard ou Premium investigar. Isso é uma janela com data pra quem usa. -->

---

<!-- _class: cor-vermelho -->
## Voltou em 15/12, com auto-apply desligado em tudo

<figure><img src="img/03-hashicorp-incidente/status-restaurado.png" alt="Status page da HashiCorp: serviço restaurado"><figcaption>HashiCorp Status [2]</figcaption></figure>

<!-- FALA (35s): Esse é o print da status page da HashiCorp, que hoje mostra Resolved. O serviço voltou no dia 15, de madrugada no nosso horário, e repara nas ações que eles pedem pro cliente: o auto-apply foi desligado em todos os workspaces e cada um tem que religar. Eles também estenderam o audit log até 28 de dezembro pra quem é Standard e Premium, e tiraram todos os bots da organização deles no GitHub. O boletim completo, com tudo que eu cito, é o HCSEC-2026-64 no fórum deles. -->

---
<!-- _class: demo cor-vermelho -->

## Três comandos pra depender menos do fornecedor

```bash
# trava providers com hash para as plataformas que a CI e o time usam
terraform providers lock -platform=linux_amd64 -platform=darwin_arm64
git add .terraform.lock.hcl

# na CI: falha se o lock file precisar mudar
terraform init -lockfile=readonly

# cópia do state remoto, para ter plano de saída
terraform state pull > backup-$(date +%F).tfstate
```

<p class="legenda">Comandos da documentação do Terraform [7]. Não rodei contra a nossa infra.</p>

<!-- FALA (35s): E como isso fica no repo. Três comandos do próprio Terraform: providers lock gera o lock file com os hashes das plataformas que a gente usa; init com lockfile readonly faz a CI falhar se alguém tentar trocar versão por fora; e state pull guarda uma cópia do state remoto. Não rodei isso aqui, é exemplo com comandos da documentação. E pra quem usa o HCP Terraform: o auto-apply voltou desligado, então vale religar workspace por workspace, sabendo o que vai aplicar. -->

---
<!-- _class: frase cor-vermelho -->

## Fornecedor de infra é dependência crítica: trava versão, tem plano de saída e cobra comunicação.

<!-- FALA (85s): Sendo crítico: tem coisa que não dá pra afirmar. A HashiCorp nunca disse se os dois incidentes estão ligados. Ela verificou as releases e as chaves, então não tem evidência de binário adulterado. Quem roda Terraform ou Vault self-hosted não foi afetado pela invasão do SaaS. E circulou no X que a IBM teria segurado a comunicação, mas isso é relato, não tem confirmação. Então a mensagem não é "Terraform é inseguro", é "fornecedor de infra é dependência crítica". O que dá pra fazer segunda-feira, sem depender de nada. Um: lock file do Terraform commitado e a CI rodando init em modo readonly, então mudança de provider só entra por PR. Dois: upgrade de dependência com uma janela de espera, que é o "evite upgrade automático" deles virando regra. Três: actions de terceiros por SHA e bot com o mínimo de permissão, porque foi bot que abriu a porta. Quatro: segredo fora do state, que a Aikido lista como prioridade, e um backup do state que a gente já testou restaurar. Se eu tivesse que resumir numa frase: trata o fornecedor de infra como dependência crítica. Versão travada, saída planejada e, na hora do contrato, cobrar como eles comunicam incidente. -->

---
<!-- _class: referencias cor-vermelho -->

## Referências

1. [Boletim HCSEC-2026-64 (HashiCorp)](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844)
2. [HashiCorp Status: unauthorized access in HCP Terraform](https://status.hashicorp.com/incidents/01M9DS6RZCX399J3JDHHHVJ65W)
3. [BleepingComputer: HashiCorp confirms Terraform cloud breach, suspends services](https://www.bleepingcomputer.com/news/security/hashicorp-confirms-terraform-cloud-breach-suspends-services/)
4. [TechTarget: HashiCorp takes HCP Terraform offline after confirmed intrusion](https://www.techtarget.com/news/hashicorp-takes-hcp-terraform-offline-after-confirmed-intrusion/877029/)
5. [The Stack: HashiCorp's silence on prolonged Terraform outage](https://www.thestack.technology/hashicorps-silence-on-prolonged-terraform-outage-has-customers-considering-their-options/)
6. [cybrsecmedia: HCP Terraform Outage Hits Day Five](https://www.cybrsecmedia.com/ibms-hashicorp-locks-cloud-customers-out-for-fifth-day-after-breach/)
7. [Terraform: Dependency Lock File](https://developer.hashicorp.com/terraform/language/files/dependency-lock)

<p class="nota">Deck publicado em matbentes.github.io/radar-semanal</p>

<!-- FALA (10s): As fontes estão todas aqui, com link. O deck fica publicado no site do radar. -->
