# Deploy rapido

Este e o caminho mais curto para tornar a ferramenta acessivel no browser sem
depender do `localhost`.

## 1. Supabase

1. Criar um projeto em Supabase.
2. Abrir **SQL Editor**.
3. Executar `supabase/schema.sql`.
4. Executar `supabase/seed.sql`.
5. Em **Project Settings -> API**, copiar:
   - Project URL
   - anon public key
   - service_role key

## 2. Vercel

1. Criar projeto na Vercel a partir do repositório ou upload do projeto.
2. Framework: Next.js.
3. Build command: `npm run build`.
4. Output: default.

## 3. Variaveis de ambiente

Obrigatorias:

```txt
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=
AUTH_REQUIRED=false
NEXT_PUBLIC_APP_URL=https://o-seu-dominio.vercel.app
```

Opcionais:

```txt
ANTHROPIC_API_KEY=
ANTHROPIC_MODEL=claude-sonnet-4-20250514
RESEND_API_KEY=
NOTIFICATIONS_FROM_EMAIL=
NOTIFICATIONS_TO_EMAIL=
NOTIFICATIONS_CRON_SECRET=
```

## 4. Validar deploy

Abrir:

```txt
https://o-seu-dominio.vercel.app/api/health
```

Deve responder:

```json
{ "ok": true }
```

Depois abrir:

```txt
https://o-seu-dominio.vercel.app/inicio
```

## 5. Ativar login

Quando quiser proteger a ferramenta:

1. Criar utilizador em **Supabase Auth -> Users**.
2. Alterar na Vercel:

```txt
AUTH_REQUIRED=true
```

3. Fazer redeploy.

Sem auth completo por projeto, esta protecao bloqueia a entrada da UI. A fase
seguinte de seguranca deve substituir queries service-role amplas por sessao de
utilizador e policies RLS por projeto.
