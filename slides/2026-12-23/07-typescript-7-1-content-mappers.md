---
marp: true
theme: radar
paginate: true
title: "TypeScript 7.1: Content Mapper API"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# TypeScript 7.1: Content Mappers
## Sistema oficial de plugins no `tsc` para importar `.sql`, `.vue` e `.toml` com tipos nativos

Nota **8,5** · média (~5 min) · Radar Tech, semana de 23/12

---

## O que mudou no TypeScript 7.1

- Lançado em **17/12/2026**, o **TypeScript 7.1** (compilador em Go) traz a **Content Mapper API** como mecanismo oficial de plugins do `tsc` e do language server nativo
- O projeto registra pacotes em `"contentMappers"` no `tsconfig.json`; o `tsc` conversa com um executável externo via **JSON-RPC em stdio** e recebe um módulo TypeScript virtual
- **Diagnósticos e span mappings nativos:** erro de coluna num `.sql` ou tipo num `.vue` aparece na linha exata no editor e no `tsc`, com hover, go-to-definition e rename sem `vue-tsc`, `svelte-check` ou watchers de codegen gravando `.d.ts` em disco
- Também inclui import attributes em ambient modules (`with { type: "text" | "bytes" | "css" }`) e pacote WebAssembly experimental

_Fonte: [Announcing TypeScript 7.1](https://devblogs.microsoft.com/typescript/announcing-typescript-7-1/) · [Colin McDonnell](https://colinhacks.com/essays/typescript-content-mappers)_

---

## Por que importa pra empresa

- **Fim da briga com codegen em disco:** projetos com GraphQL, SQL, CSS Modules, MDX, Vue, Svelte ou Astro sofrem com arquivos gerados desatualizados, conflitos de merge e drift no CI
- **Protocolo agnóstico de linguagem:** como usa JSON-RPC em stdio, um mapper pode rodar em Node, Rust ou Go e até consultar schema de banco
- **Segurança explícita:** na CLI exige a flag `--runExternalCode` (`tsc --noEmit --runExternalCode`) e no VS Code só roda com workspace confiável
- **Dá pra mostrar na prática:** configurar `contentMappers` no `tsconfig.json` e quebrar um campo num arquivo `.sql` ou `.toml` para ver o erro subir direto no `tsc`

_Fonte: [Announcing TypeScript 7.1](https://devblogs.microsoft.com/typescript/announcing-typescript-7-1/) · [Colin McDonnell](https://colinhacks.com/essays/typescript-content-mappers)_

---

## Contraponto e fontes

- **Só faz type-checking:** o TypeScript não gera JS para arquivos mapeados; em runtime você continua precisando de plugin no bundler (Vite, webpack, Next.js) ou loader `--import` no Node
- **Atenção no CI:** habilitar `--runExternalCode` executa binários de `node_modules` durante o type-check, o que exige curadoria de supply chain
- **Viés do ensaio viral:** Colin McDonnell (criador do Zod) declara que construiu o Reylo (mapper de SQL citado no post); o entusiasmo também promove sua ferramenta, e a adoção depende de migrar para a linha TS 7.x

**Fontes**
- [Microsoft DevBlogs: Announcing TypeScript 7.1](https://devblogs.microsoft.com/typescript/announcing-typescript-7-1/)
- [Colin McDonnell: TypeScript's new Content Mapper API is a big deal](https://colinhacks.com/essays/typescript-content-mappers)
- [Discussão no Hacker News](https://news.ycombinator.com/item?id=50974454)
