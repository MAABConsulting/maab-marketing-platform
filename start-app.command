#!/bin/zsh
cd "$(dirname "$0")" || exit 1

pause() {
  echo ""
  read "?Prima Enter para fechar..."
}

echo "Personal Marketing Studio - app real"
echo "Pasta: $(pwd)"
echo ""

echo "A verificar Node e npm..."
if ! command -v node >/dev/null 2>&1; then
  echo "Node nao encontrado. Instale Node 20+ antes de continuar:"
  echo "https://nodejs.org/"
  pause
  exit 1
fi

if ! command -v npm >/dev/null 2>&1; then
  echo "npm nao encontrado. Instale Node 20+ antes de continuar:"
  echo "https://nodejs.org/"
  pause
  exit 1
fi

echo "Node: $(node --version)"
echo "npm: $(npm --version)"
echo ""

if [ ! -d "node_modules" ]; then
  echo "node_modules nao existe."
  echo "A testar ligacao a registry.npmjs.org..."
  if ! npm ping --fetch-timeout=10000 --fetch-retries=0; then
    echo ""
    echo "Nao foi possivel contactar a registry do npm."
    echo "Isto costuma ser DNS, rede, VPN, proxy ou firewall."
    echo ""
    echo "Pode tentar:"
    echo "1. Desligar VPN/proxy."
    echo "2. Trocar de rede."
    echo "3. Correr no Terminal: npm config set registry https://registry.npmjs.org/"
    echo "4. Voltar a abrir este ficheiro."
    pause
    exit 1
  fi

  echo ""
  echo "A instalar dependencias..."
  npm install || {
    echo ""
    echo "npm install falhou. Veja a mensagem acima."
    echo ""
    echo "Se a mensagem falar em ERESOLVE ou dependency tree, avise-me."
    echo "Isso normalmente e uma versao de dependencia a ajustar no package.json."
    pause
    exit 1
  }
fi

if [ ! -f ".env.local" ]; then
  echo ".env.local nao existe. Vou criar a partir de .env.local.example."
  cp .env.local.example .env.local
  echo ""
  echo "Agora preencha .env.local com as chaves do Supabase e volte a correr este ficheiro."
  open -e .env.local >/dev/null 2>&1 || true
  pause
  exit 0
fi

APP_PORT=3000

if lsof -nP -iTCP:3000 -sTCP:LISTEN >/dev/null 2>&1; then
  echo "A porta 3000 ja esta em uso."
  echo "Vou testar se ela esta saudavel..."
  if curl -fsS "http://127.0.0.1:3000/api/health" >/dev/null 2>&1; then
    echo "A porta 3000 responde. Vou abrir a app existente."
  else
    echo "A porta 3000 parece presa. Vou usar uma porta alternativa."
    APP_PORT=3100
    while lsof -nP -iTCP:$APP_PORT -sTCP:LISTEN >/dev/null 2>&1; do
      APP_PORT=$((APP_PORT + 1))
    done
  fi
  echo ""
fi

if [ -d ".next" ]; then
  CACHE_NAME=".next-stale-$(date +%Y%m%d%H%M%S)"
  echo "A limpar cache antigo do Next.js: $CACHE_NAME"
  mv .next "$CACHE_NAME" || {
    echo "Nao consegui mover a pasta .next."
    echo "Feche qualquer servidor antigo e tente novamente."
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
  echo "A validacao TypeScript falhou. Pode ainda tentar arrancar, mas ha erro a corrigir."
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
npx next dev --hostname 127.0.0.1 --port "$APP_PORT" || {
  echo ""
  echo "O servidor local falhou."
  echo "Se houver uma janela antiga do Terminal aberta, feche-a ou prima Ctrl+C nela."
  pause
  exit 1
}
