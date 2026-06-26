#!/bin/zsh
cd "$(dirname "$0")" || exit 1

pause() {
  echo ""
  read "?Prima Enter para fechar..."
}

echo "Personal Marketing Studio - porta alternativa"
echo "Pasta: $(pwd)"
echo ""

CACHE_ARCHIVE="/private/tmp/plataforma-marketing-cache-$(date +%Y%m%d%H%M%S)"
mkdir -p "$CACHE_ARCHIVE"
find . -maxdepth 1 -name '.next-stale-*' -exec mv {} "$CACHE_ARCHIVE" \; >/dev/null 2>&1
find . -maxdepth 1 -name 'tsconfig.tsbuildinfo-stale-*' -exec mv {} "$CACHE_ARCHIVE" \; >/dev/null 2>&1

APP_PORT=3100
while lsof -nP -iTCP:$APP_PORT -sTCP:LISTEN >/dev/null 2>&1; do
  APP_PORT=$((APP_PORT + 1))
done

if [ -d ".next" ]; then
  CACHE_NAME=".next-stale-$(date +%Y%m%d%H%M%S)"
  echo "A limpar cache antigo do Next.js: $CACHE_NAME"
  mv .next "$CACHE_NAME" || {
    echo "Nao consegui mover a pasta .next."
    pause
    exit 1
  }
  echo ""
fi

if [ -f "tsconfig.tsbuildinfo" ]; then
  mv tsconfig.tsbuildinfo "tsconfig.tsbuildinfo-stale-$(date +%Y%m%d%H%M%S)" >/dev/null 2>&1 || true
fi

echo "A correr validacao TypeScript..."
npm run typecheck || {
  echo ""
  echo "A validacao TypeScript falhou."
  pause
  exit 1
}

APP_URL="http://127.0.0.1:$APP_PORT/calendario"
ADMIN_URL="http://127.0.0.1:$APP_PORT/administracao"

echo "A abrir $APP_URL ..."
echo "Administracao / oficina de cartoes: $ADMIN_URL"
echo "Para parar: feche esta janela ou prima Ctrl+C."
echo ""

open "$APP_URL" >/dev/null 2>&1 &
WATCHPACK_POLLING=true CHOKIDAR_USEPOLLING=true npx next dev --hostname 127.0.0.1 --port "$APP_PORT" || {
  echo ""
  echo "O servidor local falhou."
  pause
  exit 1
}
