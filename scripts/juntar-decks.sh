#!/usr/bin/env bash
# Junta 2 ou mais decks de pauta num deck combinado (Marp).
#
# Uso:
#   bash scripts/juntar-decks.sh <semana> <slug1> <slug2> [slug3 ...]
# Exemplo:
#   bash scripts/juntar-decks.sh 2026-12-16 01-agent-skills 04-menos-harness
#
# Gera slides/<semana>/combinado-<slug1>-<slug2>.md e, se o marp-cli estiver disponível
# (npx), também o HTML e o PDF ao lado em _site/<semana>/. Não faz commit nem push.
# Para publicar o deck combinado no Pages, faça commit e push do .md gerado.
# Para NÃO publicar (só usar localmente), apague o .md antes do commit.
set -euo pipefail

if [ "$#" -lt 3 ]; then
  echo "Uso: bash scripts/juntar-decks.sh <semana> <slug1> <slug2> [slug3 ...]" >&2
  exit 1
fi

semana="$1"; shift
dir="slides/$semana"
[ -d "$dir" ] || { echo "Pasta não encontrada: $dir" >&2; exit 1; }

arquivos=()
nomes=()
for s in "$@"; do
  s="${s%.md}"
  f="$dir/$s.md"
  [ -f "$f" ] || { echo "Deck de pauta não encontrado: $f" >&2; exit 1; }
  arquivos+=("$f")
  nomes+=("$s")
done

saida="$dir/combinado-$(IFS=-; echo "${nomes[*]}").md"

# Tira o frontmatter (bloco --- ... --- do começo) e as diretivas de capa de cada deck
corpo() {
  awk 'NR==1 && /^---/ {fm=1; next}
       fm && /^---/ {fm=0; next}
       fm {next}
       /^<!-- _class: capa -->/ {next}
       /^<!-- _paginate: false -->/ {next}
       {print}' "$1" | sed -e '/./,$!d'
}

{
  cat <<HTML
---
marp: true
theme: radar
paginate: true
title: "Radar Tech, semana de $(date -d "$semana" +%d/%m): pautas combinadas"
---

<!-- _class: capa -->
<!-- _paginate: false -->

# Radar Tech
## Pautas combinadas, semana de $(date -d "$semana" +%d/%m)

HTML
  i=1
  for f in "${arquivos[@]}"; do
    t=$(awk 'NR==1 && /^---/ {fm=1; next} fm && /^---/ {exit} fm && /^title:/ {sub(/^title:[[:space:]]*/, ""); print; exit}' "$f")
    t="${t%\"}"; t="${t#\"}"
    echo "$i. **${t}**"
    i=$((i+1))
  done

  for f in "${arquivos[@]}"; do
    printf '\n---\n\n'
    # A capa de cada pauta vira um slide de seção; o "## " do subtítulo vira parágrafo
    corpo "$f" | awk 'BEGIN{h1=0; sub_=0}
      !h1 && /^# / { print "## " substr($0,3); h1=1; next }
      h1 && !sub_ && /^## / { print "**" substr($0,4) "**"; sub_=1; next }
      {print}'
  done
} > "$saida"

echo "Gerado: $saida"

if command -v npx >/dev/null 2>&1; then
  mkdir -p "_site/$semana"
  npx -y @marp-team/marp-cli@4 "$saida" --theme slides/tema.css --html -o "_site/$semana/$(basename "$saida" .md).html" >/dev/null 2>&1 || true
  npx -y @marp-team/marp-cli@4 "$saida" --theme slides/tema.css --pdf --allow-local-files -o "_site/$semana/$(basename "$saida" .md).pdf" >/dev/null 2>&1 || true
  ls -1 "_site/$semana/$(basename "$saida" .md)".* 2>/dev/null || true
fi
