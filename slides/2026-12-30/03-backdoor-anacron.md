---
marp: true
theme: radar
paginate: true
title: "Backdoor no anacron do Debian roda payload como root"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# 3. Backdoor no anacron do Debian
## Código escondido desde dez/2025 roda payload como root

Nota **8,5** · média (~5 min) · Semana de 30/12/2026

---

## O que é

- O **Google Security** achou, auditando pacotes do Debian, um backdoor no **anacron 2.3-46 a 2.3-53**, presente desde **dezembro de 2025**
- Entrou como "correção" de um bug aberto pelo **próprio autor do commit**: checagem de hash dos arquivos do anacron
- O hash do único payload aceito fica **escondido numa mensagem de erro** em base64; um arquivo `/tmp/anacron-XXXXXXX` de **4 KB** que bate com o hash vira um **job oculto** (o log foi alterado pra pular ele) e roda **como root**
- O Google reproduziu com payload próprio e obteve `uid=0`; o payload real é desconhecido

_Fonte: [oss-security (Google Security)](https://www.openwall.com/lists/oss-security/2026/12/24/12)_

---

## Por que importa pra empresa (e dá pra mostrar)

- **Checar agora:** `apt-cache policy anacron` em servidores, imagens de CI e dev containers; a faixa afetada é **2.3-46 a 2.3-53**
- **Mesmo padrão do xz-utils (2024):** mudança com cara de legítima, num componente que roda como root, passando um ano despercebida
- **Conversa pro time:** como escolhemos imagem base e dependências (quem mantém, patch de mantenedor novo, builds reproduzíveis, SBOM, alerta de versão)

_Fontes: [oss-security](https://www.openwall.com/lists/oss-security/2026/12/24/12) · [xz em 2024](https://www.openwall.com/lists/oss-security/2024/03/29/4)_

---

## Contraponto e fontes

- **Alcance menor que o título:** segundo o HN, Debian stable (trixie) está na 2.3-43; o risco direto é em testing/sid e derivadas que pegaram essas versões (citam Ubuntu 26.10 e Kali, conferir)
- **Sem evidência pública de exploração**, sem CVE e sem pacote corrigido na data da publicação

**Fontes**
- [oss-security: backdoor in upstream anacron since Dec 2025](https://www.openwall.com/lists/oss-security/2026/12/24/12)
- [Matthew Garrett: Anacron was backdoored, what now](https://codon.org.uk/~mjg59/blog/p/anacron-was-backdoored-what-now/)
- [freenode: Backdoor in Debian anacron can run a hidden payload as root](https://freenode.net/article/backdoor-in-debian-anacron-can-run-a-hidden-payload-as-root)
- [Discussão no Hacker News](https://news.ycombinator.com/item?id=51041924)
