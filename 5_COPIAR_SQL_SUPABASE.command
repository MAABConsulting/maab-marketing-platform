#!/bin/zsh
cd "$(dirname "$0")" || exit 1

if [ ! -f "supabase/setup.sql" ]; then
  echo "Nao encontrei supabase/setup.sql."
  echo "Avise-me para eu regenerar o ficheiro."
  read "?Prima Enter para fechar..."
  exit 1
fi

cat "supabase/setup.sql" | pbcopy

echo "SQL copiado."
echo ""
echo "Agora faca isto:"
echo "1. Abra o seu projeto no Supabase."
echo "2. Va a SQL Editor."
echo "3. Clique em New query."
echo "4. Cole com Cmd+V."
echo "5. Clique em Run."
echo "6. Volte a abrir 3_TENTAR_APP_REAL.command."
echo ""
read "?Prima Enter para fechar..."
