#!/usr/bin/env bash
# Renderiza cada lâmina (#s1..#sN) de um carrossel HTML em PNG 1080x1440.
# Uso: render.sh <carrossel.html> <pasta-saida> [n_laminas=7]
set -euo pipefail
HTML="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
OUT="$2"; N="${3:-7}"
mkdir -p "$OUT"; OUT="$(cd "$OUT" && pwd)"
CH="${CHROME:-}"
if [ -z "$CH" ]; then
  NEWEST="$(ls -d "$HOME"/Library/Caches/ms-playwright/chromium-*/chrome-mac*/*.app/Contents/MacOS/* 2>/dev/null | sort -t- -k2 -n -r | head -1 || true)"
  for c in "$NEWEST" \
           "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
           "$(command -v chromium || true)" "$(command -v google-chrome || true)"; do
    [ -x "$c" ] && CH="$c" && break
  done
fi
[ -z "$CH" ] && { echo "Chrome/Chromium não encontrado. Defina CHROME=/caminho/do/chrome" >&2; exit 1; }
for i in $(seq 1 "$N"); do
  "$CH" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files \
    --virtual-time-budget=5000 --window-size=1080,1440 \
    --screenshot="$OUT/$(printf %02d "$i").png" "file://$HTML#s$i" 2>/dev/null
done
ls "$OUT"
