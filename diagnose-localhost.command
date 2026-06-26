#!/bin/zsh
cd "$(dirname "$0")" || exit 1

echo "Diagnostico localhost - Personal Marketing Studio"
echo "Pasta: $(pwd)"
echo ""

echo "Node:"
node --version 2>/dev/null || echo "node nao encontrado"

echo ""
echo "npm:"
npm --version 2>/dev/null || echo "npm nao encontrado"

echo ""
echo "Dependencias:"
[ -d node_modules ] && echo "node_modules: presente" || echo "node_modules: ausente"
[ -f package-lock.json ] && echo "package-lock.json: presente" || echo "package-lock.json: ausente"

echo ""
echo "Env:"
[ -f .env.local ] && echo ".env.local: presente" || echo ".env.local: ausente"

echo ""
echo "Porta 3000:"
lsof -nP -iTCP:3000 -sTCP:LISTEN 2>/dev/null || echo "nada a escutar na porta 3000"

echo ""
echo "Registry npm:"
npm ping --fetch-timeout=10000 --fetch-retries=0

echo ""
echo "Configuracao npm:"
npm config get registry 2>/dev/null || echo "nao foi possivel ler a registry"

echo ""
echo "Next.js:"
[ -x node_modules/.bin/next ] && echo "next: presente" || echo "next: ausente"

echo ""
echo "Sugestao:"
echo "Se registry npm falhar com ENOTFOUND, desligue VPN/proxy ou troque de rede."
echo "Depois volte a abrir start-app.command."

echo ""
echo "Fim do diagnostico."
read "?Prima Enter para fechar..."
