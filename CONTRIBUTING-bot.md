# Regras para o bot do radar

Regras curtas para o bot que atualiza este repo nas rodadas das 9h e 18h (horário de Manaus).

1. **Um commit por rodada**, com mensagem no formato:
   `rodada AAAA-MM-DD HHh: +N pautas`
   Exemplo: `rodada 2026-12-10 09h: +3 pautas`
2. **Nunca reescrever o histórico.** Nada de force push, rebase ou amend em commit já enviado.
3. **Só mexer na semana atual:** `semanas/AAAA-MM-DD.md` e `slides/AAAA-MM-DD.md` da próxima quarta. Semanas passadas ficam como estão.
4. **Incremental:** só acrescentar ou atualizar pautas. Não apagar nem reescrever pautas já registradas (ajuste de nota ou de tempo pode, apagar não).
5. **Atualizar os totais** no topo do arquivo da semana (pautas, minutos estimados, slides).
6. **Regenerar o deck** da semana com os tópicos de **nota acima de 8**, na ordem do ranking. Sem inventar notícia: todo tópico tem fonte linkada.
7. **Filtro:** descartar só conteúdo de iniciante. Tempo (curta ~2 min, média ~5 min, longa 10+ min) e número de slides são termômetro, não critério de descarte.
8. **Fontes:** registrar em `fontes.md` os autores dos links que o Mateus mandar. Candidatas só viram ativas com o ok do Mateus.
9. **Push na `main`.** O workflow gera o HTML e o PDF e publica no Pages: https://matbentes.github.io/radar-semanal/
10. Na rodada de **terça às 18h**, fechar o ranking e deixar o deck pronto para revisão. A rodada de **quarta às 9h** só encaixa notícia quente.
