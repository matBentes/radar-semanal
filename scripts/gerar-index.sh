#!/usr/bin/env bash
# Gera _site/index.html listando os decks em _site/*.html (mais recente primeiro),
# com links para HTML e PDF. Para cada semana, lista também os decks por pauta em
# _site/AAAA-MM-DD/*.html, os decks de apresentação completa em _site/AAAA-MM-DD/apresentacao/*.html e o texto da liderança (semanas/AAAA-MM-DD-lideranca.md), se existir.
set -euo pipefail

site="${1:-_site}"
out="$site/index.html"

decks=()
while IFS= read -r f; do
  decks+=("$(basename "$f" .html)")
done < <(find "$site" -maxdepth 1 -name '*.html' ! -name 'index.html' | sort -r)

# Título legível: pega o frontmatter "title:" do .md correspondente (em slides/)
titulo_de() {
  local md="$1" t=""
  if [ -f "$md" ]; then
    t=$(awk 'NR==1 && /^---/ {fm=1; next} fm && /^---/ {exit} fm && /^title:/ {sub(/^title:[[:space:]]*/, ""); print; exit}' "$md")
    t="${t%\"}"; t="${t#\"}"
  fi
  printf '%s' "$t"
}

esc() { sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' -e 's/>/\&gt;/g'; }

{
cat <<'HTML'
<!doctype html>
<html lang="pt-BR">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Radar Semanal</title>
<style>
  :root { --bg:#0b0f17; --surface:#141a26; --text:#e6e9ef; --muted:#8b95a7; --accent:#6ee7b7; --accent2:#60a5fa; }
  * { box-sizing: border-box; }
  body { margin:0; background:var(--bg); color:var(--text); font-family:Inter,'Helvetica Neue',Arial,sans-serif;
         background-image:radial-gradient(circle at 85% 10%,rgba(96,165,250,.12),transparent 40%),
                          radial-gradient(circle at 5% 95%,rgba(110,231,183,.10),transparent 40%); min-height:100vh; }
  main { max-width:760px; margin:0 auto; padding:64px 24px; }
  .bar { width:72px; height:6px; border-radius:3px; background:linear-gradient(90deg,var(--accent),var(--accent2)); margin-bottom:24px; }
  h1 { font-size:2.4rem; margin:0 0 8px; letter-spacing:-.02em; }
  .sub { color:var(--muted); margin:0 0 40px; }
  ul { list-style:none; padding:0; margin:0; display:grid; gap:12px; }
  li { background:var(--surface); border:1px solid #232b3b; border-radius:12px; padding:18px 20px;
       display:flex; justify-content:space-between; align-items:center; gap:16px; flex-wrap:wrap; }
  .nome { font-weight:600; font-size:1.1rem; }
  .tag { color:var(--accent); font-size:.75rem; border:1px solid var(--accent); border-radius:999px; padding:2px 8px; margin-left:8px; }
  .links a { color:var(--accent2); text-decoration:none; margin-left:16px; font-weight:600; }
  .links a:hover { text-decoration:underline; }
  footer { margin-top:48px; color:var(--muted); font-size:.85rem; }
  footer a { color:var(--muted); }
  li.semana { flex-direction:column; align-items:stretch; }
  .topo { display:flex; justify-content:space-between; align-items:center; gap:16px; flex-wrap:wrap; }
  .pautas { border-top:1px solid #232b3b; padding-top:12px; margin-top:4px; }
  .pautas h2 { font-size:.8rem; text-transform:uppercase; letter-spacing:.08em; color:var(--muted); margin:0 0 8px; font-weight:600; }
  .pautas ol { margin:0; padding-left:0; list-style:none; display:grid; gap:6px; }
  .pautas li { background:none; border:none; padding:0; display:flex; justify-content:space-between; gap:12px; flex-wrap:wrap; }
  .pautas .links a { margin-left:10px; font-weight:500; }
  .pautas .links a:first-child { margin-left:0; }
  .lider a { color:var(--accent); text-decoration:none; font-weight:600; }
</style>
</head>
<body>
<main>
  <div class="bar"></div>
  <h1>Radar Semanal</h1>
  <p class="sub">Notícias de IA, desenvolvimento, software e UI/UX para a apresentação de quarta.</p>
  <ul>
HTML

first=1
for d in "${decks[@]}"; do
  if [[ "$d" =~ ^([0-9]{4})-([0-9]{2})-([0-9]{2})$ ]]; then
    label="Semana de ${BASH_REMATCH[3]}/${BASH_REMATCH[2]}/${BASH_REMATCH[1]}"
  else
    label="$d"
  fi
  tag=""
  if [ "$first" = 1 ]; then tag='<span class="tag">mais recente</span>'; first=0; fi
  pdf=""
  [ -f "$site/$d.pdf" ] && pdf="<a href=\"$d.pdf\">PDF</a>"
  echo "    <li class=\"semana\">"
  echo "      <div class=\"topo\"><span class=\"nome\">$label$tag</span><span class=\"links\"><a href=\"$d.html\">Deck completo</a>$pdf</span></div>"

  # Decks por pauta (slides/<semana>/*.md)
  if [ -d "$site/$d" ]; then
    pautas=()
    while IFS= read -r p; do pautas+=("$p"); done < <(find "$site/$d" -maxdepth 1 -name '*.html' ! -name 'combinado-*' | sort)
    if [ "${#pautas[@]}" -gt 0 ]; then
      echo '      <div class="pautas"><h2>Decks por pauta</h2><ol>'
      for p in "${pautas[@]}"; do
        slug="$(basename "$p" .html)"
        t="$(titulo_de "slides/$d/$slug.md")"
        [ -z "$t" ] && t="$slug"
        t="$(printf '%s' "$t" | esc)"
        ppdf=""
        [ -f "$site/$d/$slug.pdf" ] && ppdf="<a href=\"$d/$slug.pdf\">PDF</a>"
        echo "        <li><span>$t</span><span class=\"links\"><a href=\"$d/$slug.html\">Slides</a>$ppdf</span></li>"
      done
      echo '      </ol>'
        comb=()
        while IFS= read -r c; do comb+=("$c"); done < <(find "$site/$d" -maxdepth 1 -name 'combinado-*.html' | sort)
        if [ "${#comb[@]}" -gt 0 ]; then
          echo '        <h2>Decks combinados</h2><ol>'
          for c in "${comb[@]}"; do
            cs="$(basename "$c" .html)"
            nomes="${cs#combinado-}"
            echo "        <li><span>$nomes</span><span class=\"links\"><a href=\"$d/$cs.html\">Slides</a></span></li>"
          done
          echo '        </ol>'
        fi
        # Decks de apresentação completa (slides/<semana>/apresentacao/*.md), criados depois da aprovação da liderança
        apres=()
        if [ -d "$site/$d/apresentacao" ]; then
          while IFS= read -r a; do apres+=("$a"); done < <(find "$site/$d/apresentacao" -maxdepth 1 -name '*.html' | sort)
        fi
        if [ "${#apres[@]}" -gt 0 ]; then
          echo '        <h2>Decks de apresentação</h2><ol>'
          for a in "${apres[@]}"; do
            aslug="$(basename "$a" .html)"
            at="$(titulo_de "slides/$d/apresentacao/$aslug.md")"
            [ -z "$at" ] && at="$aslug"
            at="$(printf '%s' "$at" | esc)"
            apdf=""
            [ -f "$site/$d/apresentacao/$aslug.pdf" ] && apdf="<a href=\"$d/apresentacao/$aslug.pdf\">PDF</a>"
            echo "        <li><span>$at</span><span class=\"links\"><a href=\"$d/apresentacao/$aslug.html\">Slides</a>$apdf</span></li>"
          done
          echo '        </ol>'
        fi
      if [ -f "semanas/$d-lideranca.md" ]; then
        echo "        <p class=\"lider\"><a href=\"https://github.com/matBentes/radar-semanal/blob/main/semanas/$d-lideranca.md\">Texto para a liderança</a></p>"
      fi
      echo '      </div>'
    fi
  fi
  echo "    </li>"
done

if [ "${#decks[@]}" -eq 0 ]; then
  echo '    <li><span class="nome">Nenhum deck ainda</span></li>'
fi

cat <<'HTML'
  </ul>
  <footer><a href="https://github.com/matBentes/radar-semanal">Repositório no GitHub</a></footer>
</main>
</body>
</html>
HTML
} > "$out"

echo "index gerado: $out (${#decks[@]} deck(s))"
