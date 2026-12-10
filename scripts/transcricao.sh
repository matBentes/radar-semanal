#!/usr/bin/env bash
# Baixa a legenda (manual ou automática) de um vídeo do YouTube e salva como texto
# com minutagem, ex.: "[12:34] texto". Não baixa o vídeo.
#
# Uso: bash scripts/transcricao.sh <video_id> [idiomas]    (idiomas padrão: en,pt)
# Saída: $RADAR_CACHE/transcricoes/<video_id>.txt  (padrão: ~/.cache/radar-semanal)
# O cache fica FORA do repo. Se já existe, não baixa de novo.
#
# Se o YouTube responder 429 ou pedir login/bot check, NÃO usa cookies nem contorna.
# Fallback legítimo e público: para vídeos do canal AI Engineer, o site oficial ai.engineer
# publica a transcrição completa de cada talk (https://ai.engineer/talks/<video_id>).
# Se nem isso existir, o script para e avisa (exit 3).
set -euo pipefail

id="${1:?uso: transcricao.sh <video_id> [idiomas]}"
langs="${2:-en,pt}"
cache="${RADAR_CACHE:-$HOME/.cache/radar-semanal}/transcricoes"
aqui="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export PATH="$PATH:$HOME/.local/bin"

command -v yt-dlp >/dev/null || { echo "yt-dlp não instalado: pip install --user yt-dlp" >&2; exit 2; }
mkdir -p "$cache"
out="$cache/$id.txt"
if [ -s "$out" ]; then echo "$out"; exit 0; fi

tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
log="$tmp/yt-dlp.log"
yt-dlp --skip-download --write-subs --write-auto-subs --sub-langs "$langs" --sub-format vtt \
  -o "$tmp/%(id)s.%(ext)s" "https://www.youtube.com/watch?v=$id" >"$log" 2>&1 || true

# prefere en, depois a primeira legenda que existir
vtt=""
for l in $(echo "$langs" | tr ',' ' '); do
  [ -f "$tmp/$id.$l.vtt" ] && { vtt="$tmp/$id.$l.vtt"; break; }
done
[ -z "$vtt" ] && vtt="$(ls "$tmp"/*.vtt 2>/dev/null | head -1 || true)"

if [ -z "$vtt" ]; then
  # fallback: transcrição oficial publicada pelo ai.engineer (só serve para vídeos do canal AI Engineer)
  pagina="$(curl -sfL -A 'Mozilla/5.0' "https://ai.engineer/talks/$id" 2>/dev/null || true)"
  slug="$(printf '%s' "$pagina" | grep -o '/api/data/transcript?slug=[A-Za-z0-9_-]*' | head -1 | sed 's/.*slug=//')"
  if [ -n "$slug" ] && curl -sfL -A 'Mozilla/5.0' "https://ai.engineer/api/data/transcript?slug=$slug&format=json" -o "$tmp/ai.json" && [ -s "$tmp/ai.json" ]; then
    python3 "$aqui/vtt2txt.py" "$tmp/ai.json" > "$out"
    echo "(fonte: transcrição oficial do ai.engineer; o YouTube bloqueou a legenda)" >&2
    echo "$out"; exit 0
  fi
  if grep -Eqi '429|Too Many Requests|Sign in to confirm|not a bot|HTTP Error 403' "$log"; then
    echo "BLOQUEADO pelo YouTube (429/bot check). Não vou contornar com cookies. Veja a decisão com o Mateus." >&2
  else
    echo "Sem legenda disponível para $id (idiomas: $langs)." >&2
  fi
  tail -3 "$log" >&2
  exit 3
fi

python3 "$aqui/vtt2txt.py" "$vtt" > "$out"
echo "$out"
