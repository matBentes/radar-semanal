---
marp: true
theme: radar
paginate: true
title: "Incidente na CI da HashiCorp e acesso indevido ao HCP Terraform"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Incidente na HashiCorp
## CI comprometida e acesso não autorizado ao HCP Terraform

Nota **9,0** · média (~5 min) · Radar Tech, semana de 16/12

---

## O que é

- **05/12:** HashiCorp identifica atividade maliciosa nos sistemas de CI
- **07/12:** boletim HCSEC-2026-64; restrições em novas releases
- **09/12 (16:13 UTC):** acesso não autorizado no **HCP Terraform**, serviços suspensos
- Self-hosted (Vault, Terraform, Packer, Boundary, Consul, Nomad) **não afetados**; sem evidência de releases comprometidas
- **11/12:** "pequeno subconjunto de clientes" afetado; clientes reclamam da falta de comunicação
- **15/12:** HCP Terraform restaurado (~133 h fora do ar), auto-apply desligado em todos os workspaces e audit log estendido até 28/12

_Fonte: [HashiCorp](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844) · [Status](https://status.hashicorp.com/incidents/01M9DS6RZCX399J3JDHHHVJ65W) · [The Stack](https://www.thestack.technology/hashicorps-silence-on-prolonged-terraform-outage-has-customers-considering-their-options/)_

---

## Por que importa pra empresa

- Terraform e Vault estão em muita stack: é supply chain de infra
- Investigação segue aberta e providers de terceiros ficam fora do escopo
- Ações práticas, já:
  - Fixar versões com o **lock file** do Terraform
  - Baixar providers só pelo **Registry oficial**
  - **Evitar upgrades automáticos** por enquanto
  - Revisar logs contra os IoCs publicados
- Se o roubo de segredos de clientes for confirmado: rotacionar primeiro credenciais de nuvem que alteram infra, depois tokens e segredos do state (orientação da Aikido, via [TechTarget](https://www.techtarget.com/news/hashicorp-takes-hcp-terraform-offline-after-confirmed-intrusion/877029/))

---

## Fontes

- [HashiCorp: HCSEC-2026-64, Security Update Regarding HashiCorp CI Systems](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844)
- [HashiCorp Status](https://status.hashicorp.com/incidents/01M9DS6RZCX399J3JDHHHVJ65W)
- [BleepingComputer](https://www.bleepingcomputer.com/news/security/hashicorp-confirms-terraform-cloud-breach-suspends-services/) · [TechTarget](https://www.techtarget.com/news/hashicorp-takes-hcp-terraform-offline-after-confirmed-intrusion/877029/) · [The Stack](https://www.thestack.technology/hashicorps-silence-on-prolonged-terraform-outage-has-customers-considering-their-options/)

_Cobertura independente desde 09/12. A HashiCorp ainda não confirmou se os dois incidentes têm relação nem se dados de clientes foram afetados._
