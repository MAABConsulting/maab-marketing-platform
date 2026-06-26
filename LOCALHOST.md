# Localhost

Ha tres modos de abrir o projeto.

## 1. Preview estatica sem localhost

Nao precisa de servidor, porta, `npm install`, Supabase nem `.env.local`.

Forma mais simples: duplo clique em:

```txt
abrir-preview.command
```

Ou abra directamente:

```txt
PREVIEW.html
```

Este e o modo mais fiavel quando `localhost` aparece como conexao recusada.

## 2. Preview estatica com localhost

Nao precisa de `npm install`, Supabase nem `.env.local`.

Forma mais simples: duplo clique em:

```txt
start-preview.command
```

Ou pelo Terminal:

```bash
cd "/Users/juliacalicchio/Desktop/pasta sem título"
npm run preview:static
```

Abrir:

```txt
http://127.0.0.1:3000
```

Este modo serve apenas `PREVIEW.html`. E util para validar a direcao visual.
Nao tem dados reais, server actions, Supabase, IA ou uploads.

Se a porta 3000 estiver ocupada:

```bash
PORT=3001 npm run preview:static
```

## 3. App real

Precisa de dependencias, `.env.local` e Supabase.

Forma mais simples: duplo clique em:

```txt
start-app.command
```

O script instala dependencias se faltarem e cria `.env.local` se ainda nao
existir.

Ou pelo Terminal:

```bash
cd "/Users/juliacalicchio/Desktop/pasta sem título"
npm install
cp .env.local.example .env.local
```

Preencher em `.env.local`:

```txt
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=
ANTHROPIC_API_KEY=
RESEND_API_KEY=
NOTIFICATIONS_FROM_EMAIL=
NOTIFICATIONS_CRON_SECRET=
```

No Supabase SQL Editor, executar pela ordem:

```txt
supabase/schema.sql
supabase/seed.sql
```

Depois:

```bash
npm run typecheck
npm run dev:local
```

Abrir:

```txt
http://127.0.0.1:3000
```

Se `npm install` falhar com `ENOTFOUND registry.npmjs.org`, o problema e rede,
DNS, VPN ou proxy. Testar:

```bash
npm ping
nslookup registry.npmjs.org
```

## Diagnostico

Duplo clique em:

```txt
diagnose-localhost.command
```

Isto verifica Node, npm, dependencias, `.env.local`, porta 3000 e acesso a
`registry.npmjs.org`.
