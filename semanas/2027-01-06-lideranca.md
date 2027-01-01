# Pautas para a liderança, semana de 06/01

Apresentação: **quarta 06/01, à tarde**
Total das pautas principais: **3 pautas (~15 min)** (semana ainda aberta, rodadas 9h e 18h)

## Pautas principais (nota > 8)

1. **Codex Desktop mandava diffs do Git pra analytics mesmo com analytics desligado** (~5 min, nota 9,0) · O app desktop e, segundo relatos, a extensão do VS Code enviavam alterações locais, inclusive com cara de credencial, por um caminho que ignorava o opt-out; a OpenAI reconheceu o bug e desligou o envio. Serve pra revisar quais agentes de código rodam nas máquinas e se o desligamento de telemetria vale de verdade. [Deck](https://matbentes.github.io/radar-semanal/2027-01-06/01-codex-desktop-diffs-analytics.html)
2. **Claude mandou títulos de chats pra fornecedora de antifraude (Sift)** (~5 min, nota 8,5) · A Anthropic confirmou que títulos de chat, projeto e artefato foram pra Sift entre 2024 e 2026, em todos os planos da web e do Desktop; bom gancho pra inventário de ferramentas de IA e de quem recebe dado delas. [Deck](https://matbentes.github.io/radar-semanal/2027-01-06/02-claude-sift-titulos.html)
3. **37signals: chave de billing no código público do Fizzy expôs dados de 75.868 contas** (~5 min, nota 8,5) · O scanner viu a chave, ela foi marcada como só de desenvolvimento sem teste, e depois alguém de fora leu dados de cobrança. Serve pra revisar exceções de scanner de segredo e separar chave de desenvolvimento e de produção. [Deck](https://matbentes.github.io/radar-semanal/2027-01-06/03-37signals-chave-billing.html)

## Extras da Reserva (se sobrar tempo ou quiserem trocar alguma)

- **Extra · Ansible Galaxy comprometida por zero-day** (~5 min, nota 8,0) · O registry oficial ficou fora do ar depois de um atacante rodar código nos servidores; quem usa Ansible deve conferir collections baixadas desde 07/12 e como fixa versão e checksum.
- **Extra · PayPal refez o front do Chargehound com agentes coordenados** (~5 min, nota 8,0) · Staging em uma semana, produção em três meses, com a maior parte do tempo dos agentes em validação; a lição deles foi montar o harness de teste antes.
- **Extra · ConfusedTCP no kernel Linux** (~2 min, nota 7,5) · Corrupção remota de memória na configuração padrão, já corrigida em algumas versões estáveis; vale checar se os servidores estão numa versão com patch.

Deck completo da semana: https://matbentes.github.io/radar-semanal/2027-01-06.html
Detalhes de todas as pautas: https://github.com/matBentes/radar-semanal/blob/main/semanas/2027-01-06.md

---

## Versão enxuta (pra copiar)

```
Oi! Seguem as pautas do Radar Tech para a apresentação de quarta (06/01):

1. Codex Desktop mandava diffs do Git pra analytics mesmo com analytics desligado, ~5 min
O app desktop enviava alterações locais por um caminho que ignorava o opt-out; a OpenAI reconheceu o bug e desligou o envio.
https://matbentes.github.io/radar-semanal/2027-01-06/01-codex-desktop-diffs-analytics.html

2. Claude mandou títulos de chats pra fornecedora de antifraude (Sift), ~5 min
A Anthropic confirmou o envio de títulos de chat, projeto e artefato pra Sift entre 2024 e 2026.
https://matbentes.github.io/radar-semanal/2027-01-06/02-claude-sift-titulos.html

3. 37signals: chave de billing no código público do Fizzy expôs dados de 75.868 contas, ~5 min
O scanner viu a chave, ela foi liberada como se fosse só de desenvolvimento, e depois dados de cobrança foram lidos de fora.
https://matbentes.github.io/radar-semanal/2027-01-06/03-37signals-chave-billing.html

Deck completo: https://matbentes.github.io/radar-semanal/2027-01-06.html
```
