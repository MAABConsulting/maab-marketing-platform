# Setup local — Personal Marketing Studio

Este guia leva-o do zero a `localhost:3000`. A ferramenta e pessoal; MAAB e
Connect sao as primeiras marcas seedadas, nao uma limitacao da aplicacao.

> **Pré-requisitos:** Node 20+, pnpm ou npm, conta Supabase, conta GitHub.

---

## 1. Obter o projeto

Se estiver a usar esta pasta local, ja pode seguir para o passo 2. Se estiver a
partilhar o codigo por artefacto, tem duas formas:

**A) Tarball (`maab-marketing-platform.tar.gz`)** — extrair em qualquer pasta nova:

```bash
mkdir -p ~/dev/personal-marketing-studio
cd ~/dev/personal-marketing-studio
tar -xzf /caminho/para/maab-marketing-platform.tar.gz
ls    # confirma os ficheiros (.env.local.example, app/, supabase/, ...)
```

**B) Git bundle (`maab-marketing-platform.bundle`)** — clona como repo Git já com o primeiro commit:

```bash
mkdir -p ~/dev/personal-marketing-studio
cd ~/dev
git clone /caminho/para/maab-marketing-platform.bundle personal-marketing-studio
cd personal-marketing-studio
git log --oneline
```

A opcao **B** preserva a historia Git.

---

## 2. Criar o projeto no Supabase

1. Aceder a <https://supabase.com> → **New project** (escolher região europeia mais próxima, ex.: `eu-west-2`).
2. Definir uma password forte para a base de dados (guardar — vai precisar dela se usar o Supabase CLI mais tarde).
3. Quando o projeto ficar pronto:
   - **Project Settings → API** → copiar **Project URL**, **anon public key** e **service_role key**.

### Aplicar o schema

No painel Supabase: **SQL Editor → New query** → colar o conteúdo de `supabase/schema.sql` → **Run**.
Repetir com `supabase/seed.sql`.

A SQL é idempotente — se correr duas vezes não duplica nem dá erro.

---

## 3. Configurar `.env.local`

Na raiz do projeto:

```bash
cp .env.local.example .env.local
```

Abrir `.env.local` e preencher:

```
NEXT_PUBLIC_SUPABASE_URL=https://<o-seu-projeto>.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=eyJ...                          # anon public key
SUPABASE_SERVICE_ROLE_KEY=eyJ...                              # service_role key (server-only)
AUTH_REQUIRED=false                                           # true exige login Supabase
ANTHROPIC_API_KEY=                                            # usado no passo IA Criativa
ANTHROPIC_MODEL=claude-sonnet-4-20250514
RESEND_API_KEY=                                               # vazio por agora — usado no Passo 8
NOTIFICATIONS_FROM_EMAIL=marketing@seudominio.com
NOTIFICATIONS_TO_EMAIL=                                       # opcional; se vazio usa o responsavel do cartao
NOTIFICATIONS_CRON_SECRET=                                    # opcional, protege endpoints de automacao
NEXT_PUBLIC_APP_URL=http://localhost:3000
```

> O `.gitignore` já protege `.env.local` — **nunca** vai ser commitado.
> Nesta fase sem login, a app usa `SUPABASE_SERVICE_ROLE_KEY` apenas em codigo
> `server-only` para conseguir ler/escrever apesar das policies RLS. Esta chave
> nunca pode ir para componentes client nem para o browser.
> Se quiser testar login, crie um utilizador em **Supabase Auth → Users** e mude
> `AUTH_REQUIRED=true`.

---

## 4. Instalar dependências e arrancar

### Preview estatica sem dependencias

Se ainda nao consegue instalar dependencias, use:

```bash
npm run preview:static
```

Abrir <http://127.0.0.1:3000>. Isto serve apenas `PREVIEW.html`.

### App real

```bash
# se usar pnpm (recomendado)
corepack enable
pnpm install
pnpm typecheck       # confirma que tudo compila
pnpm dev

# alternativa com npm
npm install
npm run dev:local
```

Abrir <http://localhost:3000> → é redirecionado para `/inicio`.

Se o seed do Supabase correu, vai ver o **modo de edicao**. Se for um Supabase
fresco sem seeds, ve o **wizard** de setup em 4 passos.

---

## 5. Push para o GitHub

Se extraiu via **tarball**:

```bash
cd ~/dev/personal-marketing-studio
git init -b main
git add -A
git commit -m "feat: initial personal marketing studio"
```

Depois (em ambos os casos):

1. Criar o repo no GitHub: <https://github.com/new>
   - Nome: `personal-marketing-studio`
   - Visibilidade: **Private** (recomendado)
   - **Não** inicializar com README/license/.gitignore (já temos os nossos)

2. Colar os comandos sugeridos pelo GitHub. Vai ser algo como:

```bash
git remote add origin git@github.com:<o-seu-utilizador>/personal-marketing-studio.git
# ou via HTTPS:
git remote add origin https://github.com/<o-seu-utilizador>/personal-marketing-studio.git

git push -u origin main
```

> Se nunca configurou SSH/PAT no GitHub, siga
> <https://docs.github.com/en/authentication/connecting-to-github-with-ssh>.

---

## 6. Checklist rapido do fluxo completo

Verifique que tudo isto funciona:

- [ ] `pnpm dev` arranca sem erros e abre `localhost:3000`
- [ ] É redirecionado para `/inicio`
- [ ] Ve as 4 contas seedadas (MAAB, ConnectTextile, ConnectF&B, ConnectIndustry)
- [ ] Ve os 7 tipos de post (Noticia, Evento, Feira nacional, Feira internacional, Conteudo interno, Newsletter, Insight)
- [ ] Consegue clicar em **Editar** numa conta, mudar algo, gravar e ver a alteracao refletida
- [ ] Consegue selecionar um par (conta x tipo) no editor de templates e ver os blocos atuais
- [ ] Abre `/calendario`
- [ ] Consegue criar um cartao sem imagem e ve estado vermelho
- [ ] Consegue editar o cartao, adicionar corpo + PNG e ve estado amarelo
- [ ] Ao editar um cartao, ve o preview renderizado pelo template da conta x tipo
- [ ] Com `ANTHROPIC_API_KEY` preenchida, consegue gerar corpo e conceito de imagem
- [ ] Consegue aprovar corpo/imagem e confirmar agendamento ate azul
- [ ] Abre `/administracao` e ve o pipeline separado por estados
- [ ] Filtros por periodo, conta, plataforma e tipo alteram a lista visivel
- [ ] Acoes de aprovacao na Administracao refletem no Calendario
- [ ] Abre `/aprovados` e ve apenas posts verdes/azuis
- [ ] Exporta corpo em Word `.doc`
- [ ] Abre o PNG do post quando existe imagem
- [ ] `GET` ou `POST /api/notifications/friday-check` responde `{ ok: true }`
- [ ] `GET` ou `POST /api/notifications/monthly-check` responde `{ ok: true }`
- [ ] Light/dark mode alterna no canto superior direito

Se algum item falhar, partilhe a mensagem de erro e eu corrijo antes de avançarmos.

---

## 7. Próximos passos

Quando isto estiver OK, a base funcional esta completa. Os proximos refinamentos
mais provaveis sao: export DOCX nativo, login/RLS real, ou polimento visual apos testar
no browser com dados reais.

A regra de evolucao mantem-se: cada passo junta schema, server actions, queries,
componentes server/client e validacao no mesmo ciclo.
