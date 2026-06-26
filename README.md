# Personal Marketing Studio

Ferramenta pessoal para planear, criar, aprovar e organizar conteudo de marketing.
As marcas MAAB e Connect entram como configuracao inicial, mas a aplicacao deve
evoluir como um assistente pessoal de marketing: contas, tipos de post,
templates, calendario, IA criativa, aprovacao e export.

> **Estado atual:** Passo 8 — fluxo principal implementado, incluindo
> notificacoes/automacoes server-side.

## Stack

- **Next.js 14** (App Router) + TypeScript
- **Supabase** (Postgres, RLS, Storage)
- **Tailwind CSS** + componentes estilo **shadcn/ui**
- **Anthropic API** para IA Criativa (passo futuro)
- **Resend** para notificacoes (passo futuro)
- Deploy previsto: **Vercel**

## Estrutura

```txt
app/
  (dashboard)/
    inicio/           # Wizard inicial + mood board operacional
    calendario/       # Cartoes, editor, status e upload PNG
    administracao/    # Pipeline de aprovacao e filtros
    aprovados/        # Posts aprovados, PNG e export de corpo
    ia-criativa/      # Atalho para IA integrada no editor
    configuracoes/    # Projeto, contas, tipos de post e templates
components/
  layout/             # Sidebar e theme toggle
  ui/                 # Primitivos de UI
lib/
  inicio/             # Queries + schemas Zod de configuracao
  supabase/           # Clients Supabase + tipos do dominio
supabase/
  schema.sql          # Tabelas, enums, triggers, RLS e bucket
  seed.sql            # Seeds MAAB/Connect, tipos e templates
```

## Funcionalidades atuais

- Wizard de primeira utilizacao em 4 passos.
- Mood board inicial com resumo de criados, a fazer, aprovados e agendados.
- Area dedicada de Configuracoes quando existem dados seedados.
- CRUD de projeto, contas, tipos de post e templates.
- Templates por par conta x tipo, guardados em JSONB.
- Navegacao principal com areas separadas para visao geral, calendario,
  pipeline, aprovados, IA e configuracoes.
- Dark mode local.
- Schema de dados preparado para posts, status, notificacoes e imagens.
- Calendario com criacao/edicao de cartoes, upload PNG e acoes de aprovacao.
- Preview do post final renderizado a partir do template conta x tipo.
- Geracao de corpo e conceito de imagem com Anthropic dentro do editor.
- Modo manual com ChatGPT: copiar prompt, colar resposta JSON e aplicar ao cartao.
- Pipeline de Administracao com filtros por estado, periodo, conta, plataforma e tipo.
- Lista de posts aprovados/agendados com corpo renderizado, PNG e export Word `.doc`.
- Automacoes de notificacao para verificacao semanal e lembretes mensais.

## Decisao atual sobre acesso a dados

Esta fase e uma ferramenta pessoal sem login. Por isso, as queries e server
actions da aplicacao usam `SUPABASE_SERVICE_ROLE_KEY` apenas em codigo
`server-only`, para nao ficarem bloqueadas pelas policies RLS `authenticated`.

Quando a autenticacao for implementada, a proxima migracao deve substituir este
uso amplo de service role por sessoes de utilizador e policies por projeto.

Existe um modo opcional de login: com `AUTH_REQUIRED=true`, o dashboard exige
autenticacao por Supabase Auth antes de entrar. Com `AUTH_REQUIRED=false`, a app
continua no modo pessoal aberto para facilitar desenvolvimento local.

## Setup local

Para o caminho mais rapido de preview/export/app real, veja
[USAR_AGORA.md](USAR_AGORA.md).

Para usar sem depender de localhost, veja [DEPLOY.md](DEPLOY.md).

Para ver uma preview visual sem instalar dependencias nem localhost, faca duplo
clique em `abrir-preview.command` ou abra `PREVIEW.html`.

Para ver a mesma preview via localhost:

```bash
npm run preview:static
```

Depois abrir <http://127.0.0.1:3000>. Ver [LOCALHOST.md](LOCALHOST.md) para
distinguir preview estatica da app real.

```bash
pnpm install
cp .env.local.example .env.local
```

Preencher `.env.local` com:

```txt
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=
AUTH_REQUIRED=false
```

Depois aplicar no SQL Editor do Supabase:

```txt
supabase/schema.sql
supabase/seed.sql
```

E arrancar:

```bash
pnpm typecheck
pnpm dev
```

Abrir <http://localhost:3000>. A raiz redireciona para `/inicio`.

## Roadmap

O plano detalhado esta em [ROADMAP.md](ROADMAP.md). A ferramenta esta
organizada em 10 fases:

- Fundacao e identidade.
- Configuracao pessoal.
- Calendario operacional.
- Editor inteligente e templates.
- IA Criativa integrada.
- Administracao e aprovacao.
- Aprovados e exportacao.
- Notificacoes e rotina.
- Seguranca, auth e dados reais.
- Ambiente real, localhost e deploy.

## Automacoes

As automacoes existem como route handlers server-only:

```txt
GET ou POST /api/notifications/friday-check
GET ou POST /api/notifications/monthly-check
```

Se `NOTIFICATIONS_CRON_SECRET` estiver definido, enviar:

```txt
Authorization: Bearer <secret>
```

Sem `RESEND_API_KEY` ou `NOTIFICATIONS_FROM_EMAIL`, as notificacoes ficam
registadas na tabela `notifications`, mas o email nao e enviado.

Se `NOTIFICATIONS_TO_EMAIL` estiver definido, os alertas vao para esse email.
Se estiver vazio, vao para o responsavel configurado no cartao.
