---
marp: true
theme: radar
paginate: true
title: "Postmortem da 1Password: entrevista falsa, SSH e deploy sem revisão"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Postmortem da 1Password
## Entrevista falsa, pivô via SSH e deploy sem revisão no CI/CD

Nota **8,5** · média (~5 min) · Radar Tech, semana de 23/12

---

## O que aconteceu

- **14/11:** falso recrutador no LinkedIn mandou um teste de código malicioso que um dev rodou no **computador pessoal**
- **14 a 17/11:** atacante usou uma **conexão SSH** existente para pivotar até o Linux corporativo (sem toda a stack de segurança) e roubar o token OAuth do GitHub CLI
- **17/11:** baixou repositórios privados de código-fonte
- **19/11:** subiu código malicioso e criou uma **release tag** que disparou deploy em produção **sem revisão de PR**
- O código rodou por **24 minutos** na região dos EUA (nomes, e-mails, metadados, verificadores SRP e tokens de recuperação; cofres não foram acessados)

_Fonte: [1Password: Root cause and remediation](https://1password.com/blog/security-incident-root-cause-remediation-nov-2026) · [The Register](https://www.theregister.com/security/2026/12/18/1password-to-ditch-corporate-linux-devices-after-bogus-job-interview-led-to-breach/5317662)_

---

## Por que importa pra empresa (checklist de segunda-feira)

- **Política no papel não segura:** acesso remoto de máquina pessoal para corporativa era proibido na política, mas só foi bloqueado tecnicamente depois do incidente
- **Release tag sem PR:** só automação aprovada deve criar tag de deploy, sempre exigindo revisão de mantenedor em pull request
- **Segredos em branch não revisada:** workflows de CI em branch aberta liam segredos do repo; credenciais de publicação devem ser emitidas por job, só para código revisado e em environment protegido
- **Dá pra checar ao vivo:** abrir as regras de tag protection e environments dos nossos repositórios no GitHub

_Fonte: [1Password: Root cause and remediation](https://1password.com/blog/security-incident-root-cause-remediation-nov-2026)_

---

## Contraponto e fontes

- A manchete de **"aposentar Linux corporativo"** simplifica demais: a falha real foi a cadeia de controles (SSH de entrada sem bloqueio técnico, EDR/MDM incompleto no Linux e CI/CD frouxo)
- Trocar o sistema operacional padroniza a frota, mas não corrige pipelines que fazem deploy de tag sem revisão
- A empresa ainda não divulgou quantos clientes foram atingidos e a validação independente da CrowdStrike segue em andamento

**Fontes**
- [1Password: November 2026 security incident, Root cause and remediation](https://1password.com/blog/security-incident-root-cause-remediation-nov-2026)
- [The Register: 1Password to ditch corporate Linux devices](https://www.theregister.com/security/2026/12/18/1password-to-ditch-corporate-linux-devices-after-bogus-job-interview-led-to-breach/5317662)
