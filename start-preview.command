#!/bin/zsh
cd "$(dirname "$0")" || exit 1

echo "Personal Marketing Studio - preview estatica"
echo "Pasta: $(pwd)"
echo ""
echo "A abrir http://127.0.0.1:3000 ..."
echo "Para parar: feche esta janela ou prima Ctrl+C."
echo ""

open "http://127.0.0.1:3000" >/dev/null 2>&1 &
npm run preview:static
