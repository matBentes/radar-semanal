#!/usr/bin/env bash
# Tira 1 frame de um vídeo do YouTube num segundo específico, para ler slide/código
# mostrado em vez de assistir. Baixa só um trecho curto (~6s) em baixa qualidade.
#
# Uso: bash scripts/frame.sh <video_id> <segundos> [altura_max=720]
# Saída: $RADAR_CACHE/frames/<video_id>_<segundos>.jpg (padrão: ~/.cache/radar-semanal)
#
# Se o YouTube bloquear (429/bot check), o script para e avisa. Sem cookies, sem contornar.
set -euo pipefail

id="${1:?uso: frame.sh <video_id> <segundos> [altura_max]}"
seg="${2:?uso: frame.sh <video_id> <segundos> [altura_max]}"
alt="${3:-720}"
cache="${RADAR_CACHE:-$HOME/.cache/radar-semanal}/frames"
export PATH="$PATH:$HOME/.local/bin"
command -v yt-dlp >/dev/null || { echo "yt-dlp não instalado: pip install --user yt-dlp" >&2; exit 2; }
command -v ffmpeg >/dev/null || { echo "ffmpeg não instalado" >&2; exit 2; }
mkdir -p "$cache"
out="$cache/${id}_${seg}.jpg"
[ -s "$out" ] && { echo "$out"; exit 0; }

tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
fim=$((seg + 6))
if ! yt-dlp -q --no-warnings -f "bv*[height<=$alt]/b[height<=$alt]" --download-sections "*${seg}-${fim}" \
     --force-keyframes-at-cuts -o "$tmp/clip.%(ext)s" "https://www.youtube.com/watch?v=$id" 2>"$tmp/err.log"; then
  if grep -Eqi '429|Too Many Requests|Sign in to confirm|not a bot|HTTP Error 403' "$tmp/err.log"; then
    echo "BLOQUEADO pelo YouTube (429/bot check). Não vou contornar com cookies." >&2
  fi
  tail -3 "$tmp/err.log" >&2
  exit 3
fi
clip="$(ls "$tmp"/clip.* | head -1)"
# frame no meio do trecho de 6s (3s depois do início do corte)
ffmpeg -loglevel error -y -ss 3 -i "$clip" -frames:v 1 -q:v 2 "$out"
echo "$out"
