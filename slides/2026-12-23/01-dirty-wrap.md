---
marp: true
theme: radar
paginate: true
title: "Dirty Wrap: qualquer usuário local vira root no Linux"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Dirty Wrap
## Qualquer usuário local vira root no Linux, com exploit público

Nota **8,5** · média (~5 min) · Radar Tech, semana de 23/12

---

## O que é

- **16/12:** CVE-2026-145930, falha no **kTLS**, o módulo de TLS do kernel Linux
- Usuário sem privilégio sobrescreve a **page cache** de arquivo que só pode ler
- O exploit reescreve o `/bin/su` em memória e dá **root em menos de 1 segundo**
- Afeta kernels desde a **v4.20** (2018); CVSS 3.1 **7,8**
- Confirmado na configuração padrão de Ubuntu, RHEL, SLES, Debian, Amazon Linux e Fedora

_Fonte: [Writeup do pesquisador](https://agus.red/DirtyWrap) · [oss-sec](https://seclists.org/oss-sec/2026/q4/1214)_

---

## Por que importa pra empresa

- **Containers:** em Ubuntu 22.04 e 24.04, escapou de um Docker padrão para root no host
- **SELinux em modo enforcing não bloqueia**
- Servidor compartilhado, runner de CI e host com vários containers são os mais expostos
- **Correção já disponível** nos branches estáveis: 6.1.195, 6.6.165, 6.12.122, 6.18.68 e 7.3.9
- Até atualizar e reiniciar: impedir o módulo `tls` de carregar (`install tls /bin/false` em `/etc/modprobe.d/`); blacklist não basta

_Fonte: [oss-sec](https://seclists.org/oss-sec/2026/q4/1214) · [Writeup do pesquisador](https://agus.red/DirtyWrap)_

---

## Contraponto e fontes

- É escalada **local**: o atacante já precisa de algum acesso à máquina (shell, conta, processo comprometido ou container)
- Não é execução remota, mas transforma um acesso pequeno em root
- Kernels de distribuição podem ser afetados fora da faixa: o RHEL 8.10 usa 4.18 com o código vulnerável

**Fontes**
- [Dirty Wrap, writeup do pesquisador](https://agus.red/DirtyWrap)
- [oss-sec: CVE-2026-145930](https://seclists.org/oss-sec/2026/q4/1214)
