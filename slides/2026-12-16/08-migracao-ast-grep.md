---
marp: true
theme: radar
paginate: true
title: "Migração com agentes: uma regra no CI (ast-grep) e uma skill descartável"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Migração com agentes
## Uma regra no CI (ast-grep) e uma skill descartável

Nota **8,5** · média (~5 min) · Radar Tech, semana de 16/12

---

## O problema e a saída

- Migração que "compila e passa nos testes" ainda pode deixar **dois jeitos de fazer tudo** e erros engolidos por fallback ([04:27](https://youtu.be/BLXKd0IUqM8?t=267))
- Saída 1: **uma regra de análise estática (ast-grep) por padrão a banir**, rodando em menos de 1 s no CI ([05:58](https://youtu.be/BLXKd0IUqM8?t=358))
- A lista de exceções da regra vira o **backlog** da migração e só encolhe
- Saída 2: uma **skill descartável** com o passo a passo, separada da skill permanente de convenções ([22:17](https://youtu.be/BLXKd0IUqM8?t=1337))

_Fonte: [AI Engineer, Justin Poehnelt](https://youtu.be/BLXKd0IUqM8)_

---

## O que o benchmark mostrou

- Código real, 32 execuções: regras sozinhas e regras + skill terminaram **8 de 8**; só a skill, **5 de 8** ([13:10](https://youtu.be/BLXKd0IUqM8?t=790))
- Regras sozinhas "trapaceiam" com atalhos (`orDie`, catch que vira lista vazia) ([13:58](https://youtu.be/BLXKd0IUqM8?t=838))
- Segundo o artigo oficial, a skill junto das regras reduziu os atalhos de **16,4 para 2,0** por execução (número do artigo, não dito na palestra)
- O linter oficial do Effect não ajudou a terminar ([21:17](https://youtu.be/BLXKd0IUqM8?t=1277))
- Dá pra mostrar ao vivo: escrever a regra, rodar no CI e ver a lista de exceções encolher

---

## Contraponto e fontes

- Benchmark **do próprio autor**, 2 a 3 repetições por configuração; serviços sintéticos feitos por quem desenhou a migração (ressalvas do artigo oficial)
- Em produção, os erros diários subiram de ~1.200 para mais de 16.000 durante a limpeza, em parte por falhas antes engolidas ([09:57](https://youtu.be/BLXKd0IUqM8?t=597))
- Números de custo, de atalhos e de erros vêm do **artigo oficial**, não foram conferidos no vídeo
- Sintaxe da regra (`inside`, `stopBy`) confere com a documentação do ast-grep

**Fontes**
- [AI Engineer: One Rule, One Throwaway Skill (YouTube)](https://youtu.be/BLXKd0IUqM8)
- [Artigo oficial do ai.engineer](https://ai.engineer/talks/BLXKd0IUqM8)
- [ast-grep: Rule Essentials](https://ast-grep.github.io/guide/rule-config.html)
