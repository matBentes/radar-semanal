#!/usr/bin/env bash
# Gera _site/index.html listando os decks em _site/*.html (mais recente primeiro),
# com links para HTML e PDF.
set -euo pipefail

site="${1:-_site}"
out="$site/index.html"

decks=()
while IFS= read -r f; do
  decks+=("$(basename "$f" .html)")
done < <(find "$site" -maxdepth 1 -name '*.html' ! -name 'index.html' | sort -r)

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
  echo "    <li><span class=\"nome\">$label$tag</span><span class=\"links\"><a href=\"$d.html\">Slides</a>$pdf</span></li>"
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
