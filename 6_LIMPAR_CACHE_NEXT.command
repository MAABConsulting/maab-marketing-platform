#!/bin/zsh
cd "$(dirname "$0")" || exit 1

pause() {
  echo ""
  read "?Prima Enter para fechar..."
}

echo "Personal Marketing Studio - limpar cache do Next.js"
echo "Pasta: $(pwd)"
echo ""

if lsof -nP -iTCP:3000 -sTCP:LISTEN >/dev/null 2>&1; then
  echo "Ainda existe um servidor na porta 3000."
  echo ""
  echo "Feche a janela antiga do Terminal ou prima Ctrl+C nela."
  echo "Depois volte a abrir este ficheiro."
  echo ""
  lsof -nP -iTCP:3000 -sTCP:LISTEN
  pause
  exit 1
fi

if [ ! -d ".next" ]; then
  echo "Nao existe cache .next para limpar."
  pause
  exit 0
fi

CACHE_NAME=".next-stale-$(date +%Y%m%d%H%M%S)"
mv .next "$CACHE_NAME" || {
  echo "Nao consegui mover a pasta .next."
  pause
  exit 1
}

echo "Cache antigo movido para: $CACHE_NAME"
echo ""
echo "Agora abra 3_TENTAR_APP_REAL.command."
pause
