# Pautas para a liderança, semana de 30/12

Apresentação: **quarta 30/12, à tarde**
Total das pautas principais: **4 pautas (~20 min)** (semana ainda aberta, rodadas 9h e 18h)

## Pautas principais (nota > 8)

1. **Databricks roda 700+ "software factories" de agentes de código** (~5 min, nota 8,5) · Modelo concreto de como colocar agentes pra entregar PRs com governança (mandato do que merge sozinho, aprovação humana, sandbox, controle de custo), com números da própria Databricks; dá pra testar com uma fábrica pequena aqui. [Deck](https://matbentes.github.io/radar-semanal/2026-12-30/01-databricks-software-factory.html)
2. **Neon vs. Opus: como a Cognition escolheu o modelo do Devin** (~5 min, nota 8,5) · Mostra como avaliar modelo de IA pelos sinais do nosso próprio fluxo (PR mergeado, retrabalho, reclamação de escopo) em vez de ranking, e por que tool com efeito irreversível precisa dizer o que não é permissão. [Deck](https://matbentes.github.io/radar-semanal/2026-12-30/02-devin-neon-vs-opus.html)
3. **Backdoor escondido no anacron do Debian** (~5 min, nota 8,5) · Ataque de supply chain no estilo xz que rodava código como root; vale checar servidores e imagens de CI e revisar como escolhemos imagem base e dependências. [Deck](https://matbentes.github.io/radar-semanal/2026-12-30/03-backdoor-anacron.html)
4. **Claude Desktop tinha um módulo cifrado ligado pelo servidor (Umber Finch)** (~5 min, nota 8,5) · A Anthropic confirmou um teste secreto de fingerprint de dispositivo no app desktop, já desligado; bom gancho pra definir política de quais ferramentas de IA rodam nas máquinas de dev e o que exigimos do fornecedor. [Deck](https://matbentes.github.io/radar-semanal/2026-12-30/04-claude-desktop-umber-finch.html)

## Extras da Reserva (se sobrar tempo ou quiserem trocar alguma)

- **Extra · Invasão na ZeroTier e chaves de controller expostas** (~5 min, nota 8,0) · Quem usa ZeroTier pra VPN ou acesso a servidores deve recriar as redes e resetar o MFA; bom gancho pra revisar dependência de VPN gerenciada.
- **Extra · Tipos e checks no loop dos agentes: ajudam ou só custam?** (~5 min, nota 8,0) · Estudo da Evil Martians não viu ganho de taxa de solução com tipos e mediu 20% a 28% do tempo do agente gasto com o checker, enquanto o Addy Osmani defende transformar cada erro pego em teste, lint ou tipo; ajuda a decidir quanto check pôr no CI dos agentes aqui.
- **Extra · Como dar tarefas maiores ao Claude Code sem perder o controle** (~5 min, nota 7,5) · Dicas práticas pra o agente verificar o próprio trabalho (subir a app, rodar testes num hook, regras do que ele pode fazer sozinho); dá pra testar num repo nosso.

Deck completo da semana: https://matbentes.github.io/radar-semanal/2026-12-30.html
Detalhes de todas as pautas: https://github.com/matBentes/radar-semanal/blob/main/semanas/2026-12-30.md

---

## Versão enxuta (pra copiar)

```
Oi! Seguem as pautas do Radar Tech para a apresentação de quarta (30/12):

1. Software factories da Databricks: agentes de código entregando PRs com governança, ~5 min
Modelo de mandato, aprovação humana, sandbox e controle de custo que dá pra testar aqui com uma fábrica pequena.
https://matbentes.github.io/radar-semanal/2026-12-30/01-databricks-software-factory.html

2. Neon vs. Opus: como a Cognition escolheu o modelo do Devin, ~5 min
Avaliar modelo de IA pelos sinais do nosso fluxo, não por ranking, e cuidar das permissões de tools irreversíveis.
https://matbentes.github.io/radar-semanal/2026-12-30/02-devin-neon-vs-opus.html

3. Backdoor escondido no anacron do Debian, ~5 min
Ataque de supply chain no estilo xz rodando como root: checar servidores e imagens de CI e revisar como escolhemos dependências.
https://matbentes.github.io/radar-semanal/2026-12-30/03-backdoor-anacron.html

4. Claude Desktop e o módulo cifrado Umber Finch, ~5 min
Teste secreto de fingerprint de dispositivo, já desligado: hora de ter política pra ferramentas de IA nas máquinas de dev.
https://matbentes.github.io/radar-semanal/2026-12-30/04-claude-desktop-umber-finch.html

Deck completo: https://matbentes.github.io/radar-semanal/2026-12-30.html
```
