---
marp: true
theme: radar
paginate: true
title: "Cripto: P-256 perde a confiança dos navegadores"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Cripto: P-256 sai de cena
## Navegadores e Windows deixam de confiar em CA P-256 no começo de 2027

Nota **8,5** · média (~5 min) · Radar Tech, semana de 16/12

---

## O que mudou

- **02 a 07/12:** governo dos EUA e NIST mandam acelerar a migração pós-quântica; OpenAI e Anthropic dizem que IA achou fraquezas em parte da cripto em uso (sem dizer qual)
- **23/02/2027:** Windows deixa de confiar em CA com chave P-256
- **15/03/2027:** Chrome, Apple e Edge rejeitam cadeias com CA P-256
- **Provisório:** CA em **P-384** (não é pós-quântica, só mais margem) até os certificados PQ públicos chegarem, previstos para o início de 2027

_Fonte: [Cloudflare](https://blog.cloudflare.com/pq-your-domain/) · [SecurityWeek](https://www.securityweek.com/openai-anthropic-confirm-cryptographic-flaws-as-browsers-move-away-from-p-256/)_

---

## O que fazer na empresa

- **Certificado gerenciado pela Cloudflare:** nada, ela reemite em P-384 até **15/01/2027**
- **Certificado próprio:** checar a chave da CA em cada cadeia e trocar antes de **23/02/2027**
- Inventário: domínios públicos, internos, apps e integrações com parceiros
- **TLS 1.3 ligado:** é o único caminho para a troca de chave pós-quântica (X25519MLKEM768)
- **Ao vivo:** Chrome, Inspecionar, aba Security; ou `openssl s_client -connect <host>:443 -showcerts`

_Fonte: [Cloudflare](https://blog.cloudflare.com/pq-your-domain/)_

---

## Contraponto e fontes

- O ataque segue sem método público; especialistas falam em curvas **enfraquecidas, não quebradas**
- 11/12: criptógrafos (Dan Boneh, Mihir Bellare, Ran Canetti e outros) pedem acesso aos modelos para quem defende
- A Cloudflare vende a solução; as datas vêm dos programas de raiz

**Fontes**
- [Cloudflare](https://blog.cloudflare.com/pq-your-domain/) · [Carta dos criptógrafos](https://cryptography-letter.ai) · [OpenAI e Anthropic](https://openai.com/index/joint-statement-recent-advances-cryptography/)
- [SecurityWeek](https://www.securityweek.com/openai-anthropic-confirm-cryptographic-flaws-as-browsers-move-away-from-p-256/) · [Filippo Valsorda](https://words.filippo.io/nsa-advisory/) · [PostQuantum.com](https://postquantum.com/security-pqc/256-bit-elliptic-curves-broken/)
