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
11. **Deck por pauta:** para cada pauta com **nota acima de 8**, manter um deck curto em `slides/AAAA-MM-DD/NN-<slug>.md` (2 a 4 slides: capa da pauta, o que é, por que importa pra empresa / dá pra mostrar na prática, contraponto se houver, fontes). `NN` é a posição no ranking. Se a nota de uma pauta mudar, reordene os números. Se cair para 8 ou menos, tire o deck dela da pasta.
12. **Texto para a liderança:** manter `semanas/AAAA-MM-DD-lideranca.md` em sincronia com o ranking: pautas com nota acima de 8 primeiro, depois 2 ou 3 extras da Reserva marcadas como extras. Cada linha tem título, uma frase de por que importa pra empresa, tempo estimado e o link do deck individual (https://matbentes.github.io/radar-semanal/AAAA-MM-DD/NN-<slug>.html). Curto, sem travessão.
13. **Deck completo da semana** (`slides/AAAA-MM-DD.md`) continua existindo junto com os decks por pauta.
14. **Deck combinado sob demanda:** `bash scripts/juntar-decks.sh AAAA-MM-DD <slug1> <slug2>` junta decks de pauta. Só faça commit do combinado se o Mateus pedir para publicar.
15. **Sincronia:** a cada rodada, conferir que semana, deck completo, decks por pauta e texto da liderança contam a mesma história (mesmas pautas, mesmas notas).

16. O arquivo semanas/AAAA-MM-DD-lideranca.md termina com uma "Versão enxuta (pra copiar)": bloco de código sem notas nem extras, só título + tempo, uma frase de por que importa e o link do deck individual, mais o link do deck completo. Mantenha em sincronia com o ranking.
17. **Apresentação completa só depois da aprovação.** O deck de `slides/AAAA-MM-DD/NN-<slug>.md` é resumo (4 slides) para a liderança. Quando o Mateus avisar no chat que uma pauta foi aprovada, crie `slides/AAAA-MM-DD/apresentacao/NN-<slug>.md` (publicado em `https://matbentes.github.io/radar-semanal/AAAA-MM-DD/apresentacao/NN-<slug>.html`) sem alterar o resumo. Não crie apresentação completa por conta própria.
18. **Formato da apresentação completa:** 10 a 14 slides (8 a 10 min), `theme: radar-apresentacao`, poucos bullets por slide, números em destaque, **notas do apresentador em comentário `<!-- FALA: ... -->` em todo slide** e fonte linkada no rodapé de todo slide com número. Estrutura: capa, contexto, o que é (com diagrama), casos, demo ou como testar na prática, como aplicar na empresa, riscos e contrapontos (cruzar com outras fontes, ser crítico), perguntas, fontes. Leia as fontes de verdade antes de escrever. Nunca invente número ou citação, e marque o que não foi confirmado.
19. **Checar antes do push:** gerar os PNGs em `/workspace/preview/<pasta>/` (comando no README), abrir alguns e conferir que nada estoura o slide. Sem travessão. Depois do deploy, confirmar com curl que a URL da apresentação e o index respondem 200. A apresentação entra sozinha no index, em "Decks de apresentação".
