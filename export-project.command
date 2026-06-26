#!/bin/zsh
cd "$(dirname "$0")" || exit 1

TAR_OUTPUT="personal-marketing-studio-current.tar.gz"
ZIP_OUTPUT="personal-marketing-studio-current.zip"

echo "A criar pacotes exportaveis:"
echo "- $TAR_OUTPUT"
echo "- $ZIP_OUTPUT"
echo "Isto exclui .git, node_modules, .env.local e artefactos antigos."
echo ""

tar \
  --exclude=".git" \
  --exclude="node_modules" \
  --exclude=".next" \
  --exclude=".next-stale-*" \
  --exclude=".env.local" \
  --exclude=".DS_Store" \
  --exclude=".claude" \
  --exclude="maab-marketing-platform.bundle" \
  --exclude="maab-marketing-platform.tar.gz" \
  --exclude="personal-marketing-studio-current.tar.gz" \
  --exclude="personal-marketing-studio-current.zip" \
  --exclude="tsconfig.tsbuildinfo" \
  --exclude="tsconfig.tsbuildinfo-stale-*" \
  -czf "$TAR_OUTPUT" .

zip -qry "$ZIP_OUTPUT" . \
  -x ".git/*" \
  -x "node_modules/*" \
  -x ".next/*" \
  -x ".next-stale-*/*" \
  -x ".env.local" \
  -x ".DS_Store" \
  -x ".claude/*" \
  -x "maab-marketing-platform.bundle" \
  -x "maab-marketing-platform.tar.gz" \
  -x "personal-marketing-studio-current.tar.gz" \
  -x "personal-marketing-studio-current.zip" \
  -x "tsconfig.tsbuildinfo" \
  -x "tsconfig.tsbuildinfo-stale-*"

echo ""
echo "Pacotes criados:"
echo "$(pwd)/$TAR_OUTPUT"
echo "$(pwd)/$ZIP_OUTPUT"
echo ""
echo "Pode enviar um destes ficheiros para outra pasta ou maquina."
echo ""
read "?Prima Enter para fechar..."
