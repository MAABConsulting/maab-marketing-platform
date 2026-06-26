#!/bin/zsh
cd "$(dirname "$0")" || exit 1

echo "A abrir a previa visual..."
echo "Se nada abrir, abra manualmente o ficheiro PREVIEW.html nesta pasta."
open "PREVIEW.html"
