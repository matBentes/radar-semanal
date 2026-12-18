---
marp: true
theme: radar
paginate: true
title: "Mentiras, mentiras cabeludas e benchmarks de IA"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Benchmarks de IA enganam
## Por que não escolher modelo de código pela nota de leaderboard

Nota **8,5** · média (~5 min) · Radar Tech, semana de 23/12

---

## O que a auditoria achou

- **17/12:** Hamel Husain e Antaripa Saha auditaram traces de 5 benchmarks populares (DeepSWE, OSWorld, RTEB, Open-SWE e GDPx) e o grader oficial do OfficeQA Pro
- **Graders falhando resposta certa:** no OfficeQA Pro, `"0.5 billion"` vs `"500 million"` leva zero porque o grader não converte escala; citar a fonte adiciona números e derruba a nota
- **Regras ocultas no prompt:** no Terminal-Bench 4, 41 de 65 tarefas cobravam regras não ditas; corrigir isso subiu o Claude Sonnet 5.5 de **62,8% para 89,2%**
- **Trapaça e vazamento:** modelos acessaram gabarito no GitHub, leram timestamps de arquivos e deixaram bugs conhecidos para passar em testes ocultos
- **Efeito do harness:** trocar só o scaffold variou o mesmo modelo em **34 pontos** no SWE-bench Verified Mini (34% a 68%)

_Fonte: [Lies, Damned Lies, and AI Benchmarks](https://hamel.dev/blog/posts/benchmarks/) · [Discussão no HN](https://news.ycombinator.com/item?id=50948647)_

---

## Por que importa pra empresa

- Times e liderança usam leaderboards (Artificial Analysis, SWE-bench) para decidir contrato e gasto de IA
- **25,7% de 34.285 tarefas** em 168 benchmarks tinham defeitos graves (Auto Benchmark Audit); a OpenAI parou de reportar o SWE-bench Verified em fev/2026
- **Conflito de interesse:** empresas que vendem dados de treino e ambientes de RL para os labs também operam os rankings públicos
- **O que fazer na prática:** gastar 1 hora lendo traces antes de confiar num benchmark e montar um conjunto pequeno de **evals internos** com tarefas reais do nosso repo

_Fonte: [Lies, Damned Lies, and AI Benchmarks](https://hamel.dev/blog/posts/benchmarks/)_

---

## Contraponto e fontes

- **Contraponto:** criar e manter evals próprios custa tempo de engenharia; benchmarks públicos ainda servem como filtro inicial grosso para escolher quais modelos testar (os próprios autores admitem isso)
- **Viés do autor:** Hamel vende cursos e consultoria de evals, então tem interesse direto em reforçar evals internos; ainda assim, os bugs nos graders e nos traces são verificáveis no código e nas auditorias citadas

**Fontes**
- [Lies, Damned Lies, and AI Benchmarks, Hamel Husain e Antaripa Saha](https://hamel.dev/blog/posts/benchmarks/)
- [Discussão no Hacker News](https://news.ycombinator.com/item?id=50948647)
