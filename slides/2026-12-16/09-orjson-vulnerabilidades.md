---
marp: true
theme: radar
paginate: true
title: "orjson: falhas críticas em biblioteca JSON do Python, sem correção do mantenedor"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# orjson
## Falhas críticas em biblioteca JSON do Python, sem correção do mantenedor

Nota **9,0** · média (~5 min) · Radar Tech, semana de 16/12

---

## O que aconteceu

- **10/12:** Trail of Bits e OpenAI (achados independentes) revelam falhas no **orjson**, ~8 milhões de downloads por dia, ~3 mil pacotes dependem direto e ~17 mil indireto
- **Serializar** dado não confiável: estouro de heap, com possível execução de código (CVE-2026-111186)
- **Ler** JSON: cache de chaves com hash fraco permite forjar payloads (o exemplo do post vira um JWT com `admin: true`)
- **Sem versão corrigida:** o mantenedor não confirmou nem corrigiu desde 06/08; saíram a 3.12.0 e a 3.13.0 sem correção
- Afetadas: 3.13.0, toda a 3.12.x e 3.11.x e, pelo menos, até a 3.10.6. **Não faça downgrade.**

_Fonte: [Trail of Bits](https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/) · [CVE-2026-111186](https://www.cve.org/CVERecord?id=CVE-2026-111186)_

---

## O que fazer hoje

- **Descobrir quem usa:** `uv tree --frozen --invert --package orjson` ou `pip show orjson | grep Required-by` (comandos do artigo)
- Dependentes citados pelo Simon Willison: vLLM, AutoGPT, Streamlit, DSPy
- **Sair do orjson:** `json` da biblioteca padrão ou `pydantic_core`/`jiter` (mais lentos, sem tipos NumPy)
- **Ponte:** `meteorjson`, fork compatível da Trail of Bits, com correções prometidas até **31/05/2027**
- Dá pra mostrar ao vivo: rodar o comando num projeto nosso e ver quem puxa a biblioteca

_Fonte: [Trail of Bits](https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/) · [Simon Willison](https://simonwillison.net/2026/Dec/11/unpatched-critical-vulnerabilities-in-orjson/)_

---

## Contraponto e fontes

- A recomendação vem de quem criou o fork; mas a OpenAI achou as falhas de forma independente e o CERT atribuiu CVEs próprios
- Segundo o CVE, **sem evidência de exploração em produção**
- Fork de terceiro e com prazo: trocar é decisão de supply chain (fixar versão, plano de saída)

**Fontes**
- [Trail of Bits](https://blog.trailofbits.com/2026/12/10/unpatched-critical-vulnerabilities-in-orjson/) · [CVE-2026-111186](https://www.cve.org/CVERecord?id=CVE-2026-111186)
- [Python.org](https://discuss.python.org/t/critical-unpatched-vulnerabilities-in-orjson/110563) · [oss-security](https://openwall.com/lists/oss-security/2026/12/11/1) · [Simon Willison](https://simonwillison.net/2026/Dec/11/unpatched-critical-vulnerabilities-in-orjson/)
