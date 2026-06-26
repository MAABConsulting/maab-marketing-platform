#!/bin/zsh
set -e
cd "$(dirname "$0")"

echo "Marketing Studio - atualizar GitHub"
echo "Pasta: $(pwd)"
echo ""

echo "A verificar ficheiros que nao devem ir para o GitHub..."
if git status --short --ignored | grep -E '(^!! .env.local|^!! .next/|^!! node_modules/)' >/dev/null; then
  echo "OK: ficheiros locais sensiveis/gerados estao ignorados."
fi

echo ""
echo "A preparar commit..."
git add -A

if git diff --cached --quiet; then
  echo "Nao ha alteracoes novas para enviar."
else
  git commit -m "feat: atualizar plataforma operacional de marketing"
fi

echo ""
echo "A enviar para GitHub..."
git push origin main

echo ""
echo "Concluido. O repositorio GitHub foi atualizado."
echo "Prima Enter para fechar."
read
