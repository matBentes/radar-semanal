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

_Fonte: [HashiCorp](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844)_

---

## Por que importa pra empresa

- Terraform e Vault estão em muita stack: é supply chain de infra
- Investigação segue aberta e providers de terceiros ficam fora do escopo
- Ações práticas, já:
  - Fixar versões com o **lock file** do Terraform
  - Baixar providers só pelo **Registry oficial**
  - **Evitar upgrades automáticos** por enquanto
  - Revisar logs contra os IoCs publicados

---

## Fontes

- [HashiCorp: HCSEC-2026-64, Security Update Regarding HashiCorp CI Systems](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844)

_Uma fonte primária só. Sem segunda fonte confirmando até esta rodada._
