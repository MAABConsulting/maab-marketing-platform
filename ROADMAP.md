# Roadmap da ferramenta pessoal

Este roadmap trata a aplicacao como uma ferramenta pessoal de marketing. O
objetivo e evoluir com frontend, backend, base de dados e validacoes sempre no
mesmo ciclo, evitando funcionalidades soltas que depois nao conversam entre si.

## Visao do produto

A ferramenta deve funcionar como um estudio pessoal de marketing:

1. configurar marcas, contas, plataformas, idiomas e templates;
2. planear conteudo num calendario editorial;
3. criar posts com apoio de IA;
4. aprovar corpo, imagem e agendamento;
5. exportar ou preparar publicacao;
6. receber lembretes para manter a rotina editorial.

MAAB e Connect entram como dados iniciais, mas nao devem limitar o produto. A
estrutura deve permitir que a utilizadora adicione outras marcas, projetos,
idiomas, plataformas e formatos de conteudo.

## Principios de desenvolvimento

- Cada fase deve entregar backend + frontend + validacao.
- O calendario e o centro operacional da ferramenta.
- IA deve aparecer dentro do fluxo de criacao, nao como uma area isolada.
- Templates devem gerar conteudo renderizado, mas manter dados editaveis.
- O uso de `SUPABASE_SERVICE_ROLE_KEY` e temporario e apenas server-only.
- O preview estatico ajuda na direcao visual, mas a validacao final exige app
  real com Supabase.

## Fase 1 — Fundacao e identidade

Estado: parcialmente implementada.

Objetivo: garantir que a ferramenta esta posicionada como um workspace pessoal,
com estrutura clara e linguagem consistente.

Entregaveis:

- Nome, descricao e textos do produto alinhados com ferramenta pessoal.
- Navegacao principal com areas estaveis: Inicio, Calendario, IA Criativa,
  Administracao, Aprovados e Configuracoes.
- Documentacao atualizada para explicar preview, app real e fluxo de trabalho.
- Roadmap dividido por fases de produto, nao apenas por ficheiros tecnicos.

Areas principais:

- `README.md`
- `SETUP.md`
- `LOCALHOST.md`
- `ROADMAP.md`
- `app/layout.tsx`
- `components/layout/sidebar-nav.tsx`

Criterios de aceitacao:

- A ferramenta nao parece uma plataforma corporativa fechada da MAAB.
- MAAB/Connect aparecem apenas como configuracao inicial.
- Uma pessoa nova consegue entender o objetivo do produto lendo `README.md` e
  `ROADMAP.md`.

Riscos:

- Textos e nomes ainda podem misturar "plataforma" com "ferramenta pessoal".
- O preview estatico pode ficar desalinhado da app real se nao for atualizado
  junto com mudancas de UX.

## Fase 2 — Configuracao pessoal

Estado: implementada como primeira versao.

Objetivo: permitir que a utilizadora configure o sistema antes de criar
conteudo.

Entregaveis:

- Projeto/workspace pessoal.
- Contas ou marcas.
- Plataformas por conta.
- Idiomas por conta.
- Tipos de post.
- Templates por par conta x tipo de post.
- Wizard de primeira utilizacao.
- Modo de settings para edicao depois dos dados iniciais existirem.

Areas principais:

- `app/(dashboard)/inicio/`
- `lib/inicio/`
- `supabase/schema.sql`
- `supabase/seed.sql`

Criterios de aceitacao:

- E possivel ver e editar contas.
- E possivel ver e editar tipos de post.
- Templates podem ser compostos por blocos fixos, variaveis, links e footer.
- A validacao do frontend e do backend usa schemas coerentes.

Riscos:

- Ainda nao existe login real; por enquanto a app usa service role no servidor.
- Templates muito complexos podem exigir uma UI mais rica de edicao.
- Pode ser necessario separar "marca", "cliente" e "projeto" em conceitos
  distintos no futuro.

## Fase 3 — Calendario operacional

Estado: implementada como primeira versao; refinamento de progresso aplicado.

Objetivo: transformar o calendario no lugar onde o trabalho diario acontece.

Entregaveis:

- Criacao de cartoes de posts.
- Edicao de conta, plataforma, tipo, data, link, responsavel e notas.
- Estados visuais: vermelho, amarelo, verde e azul.
- Checklist rapido por cartao: corpo, imagem e aprovacoes.
- Upload de imagem PNG.
- Acoes de aprovacao para corpo, imagem e agendamento.
- Agrupamento por data.
- Arranque rapido com exemplos iniciais quando o calendario ainda esta vazio.
- Planeador visual com vistas de mes, semana e status, inspirado em calendario
  editorial: cada dia mostra os conteudos com cor do estado.
- Refinamento visual aplicado: layout mais leve, navegacao mais clara,
  superficies com melhor hierarquia e cartoes de calendario mais editoriais.

Areas principais:

- `app/(dashboard)/calendario/page.tsx`
- `app/(dashboard)/calendario/actions.ts`
- `app/(dashboard)/calendario/_components/calendar-client.tsx`
- `lib/posts/`
- `supabase/schema.sql`

Criterios de aceitacao:

- Criar post incompleto gera estado vermelho.
- Adicionar corpo completo e imagem move o post para revisao.
- Aprovar corpo e imagem permite chegar ao estado verde.
- Confirmar agendamento move o post para azul.
- Posts que exigem link nao podem ser salvos corretamente sem link.
- O utilizador consegue perceber o que falta em cada cartao sem abrir detalhes.
- Se nao houver cartoes, e possivel criar exemplos para testar o fluxo completo.
- E possivel alternar entre visao mensal, semanal e pipeline por status.
- A interface deve ser limpa e moderna sem parecer um CRM pesado.

Riscos:

- A experiencia visual ainda precisa ser testada no browser real.
- Sem Supabase real, nao ha validacao completa de upload, triggers e joins.
- O calendario pode precisar de vista mensal/semanal mais refinada.

## Fase 4 — Editor inteligente e templates

Estado: implementada como primeira versao; refinamento de checklist, preview e
editor por secoes aplicado.

Objetivo: transformar cada post num objeto editavel, renderizado e validavel.

Entregaveis:

- Editor de corpo estruturado por campos/paragrafos.
- Checklist dentro do editor para corpo, imagem, link, aprovacoes e agendamento.
- Preview renderizado com base no template.
- Suporte a blocos fixos, variaveis, link e footer.
- Campos derivados de titulo, paragrafos, CTA, hashtags e link.
- Metadados de preview: caracteres renderizados, obrigatoriedade de link e estado da imagem.
- Editor reorganizado por fluxo de trabalho: progresso, planeamento, conteudo,
  imagem, IA Criativa e preview final.
- Validacao de corpo completo antes de aprovacao: titulo, paragrafos, CTA,
  hashtags, link quando obrigatorio e campos FR em contas bilingues.
- Preparacao para variacoes por idioma e plataforma.

Areas principais:

- `lib/templates/render.ts`
- `lib/posts/schemas.ts`
- `app/(dashboard)/calendario/_components/calendar-client.tsx`

Criterios de aceitacao:

- Um template configurado em Configuracoes aparece corretamente no editor.
- O conteudo editavel nao se perde ao renderizar o post final.
- Campos obrigatorios por tipo de post sao respeitados.
- O editor deixa claro o que falta antes de aprovar ou agendar.

Riscos:

- Se os templates crescerem demais, JSONB manual pode ficar dificil de manter.
- Pode ser necessario criar versoes de template por plataforma.
- O editor atual ainda e funcional, mas nao e um editor rico.

## Fase 5 — IA Criativa integrada

Estado: implementada como primeira versao; refinamento de modo, tom e contexto aplicado.

Objetivo: usar IA para acelerar criacao sem tirar controlo da utilizadora.

Entregaveis:

- Geracao de corpo do post a partir de contexto.
- Geracao de conceito de imagem.
- Modos de geracao: criar rascunho, melhorar texto, encurtar e gerar variacoes.
- Tons de escrita: profissional, proximo, direto, institucional e comercial.
- Campo de notas/instrucoes para orientar a IA.
- Direcao criativa resumida apos gerar corpo.
- Modo manual com ChatGPT sem custo de API: copiar prompt, colar resposta JSON e
  aplicar ao cartao.
- Aceitar e editar resultado dentro do calendario.
- Cliente Anthropic server-only via `fetch`.

Areas principais:

- `app/api/ai/generate-body/route.ts`
- `app/api/ai/generate-image-concept/route.ts`
- `lib/ai/`
- `lib/anthropic/`
- `app/(dashboard)/calendario/_components/calendar-client.tsx`

Criterios de aceitacao:

- A IA usa conta, tipo de post, template, link e notas como contexto.
- A IA respeita intencao e tom escolhidos no editor.
- O resultado gerado pode ser editado antes de guardar.
- O fluxo manual funciona mesmo sem `ANTHROPIC_API_KEY`.
- Falta de `ANTHROPIC_API_KEY` gera erro controlado, nao quebra a app inteira.
- O prompt instrui a IA a nao inventar datas, estatisticas, parcerias ou claims.

Riscos:

- Prompts precisam de teste real com conteudo da utilizadora.
- Pode ser necessario guardar historico de geracoes/regeneracoes.
- Custos e limites da API devem ser considerados antes de uso intensivo.

## Fase 6 — Administracao e aprovacao

Estado: implementada como primeira versao; refinamento de painel de decisao aplicado.

Objetivo: dar uma visao executiva do que precisa de atencao.

Entregaveis:

- Pipeline por estado.
- Filtros por estado, periodo, conta, plataforma e tipo.
- Filtro de prioridade: bloqueados, prontos para aprovar e com data proxima.
- Contadores de volume.
- Indicadores superiores: bloqueados, prontos para aprovar, esta semana e aprovados por agendar.
- Razoes de bloqueio por cartao.
- Acoes rapidas de aprovacao/reset.

Areas principais:

- `app/(dashboard)/administracao/page.tsx`
- `app/(dashboard)/administracao/_components/admin-pipeline-client.tsx`
- `app/(dashboard)/calendario/actions.ts`
- `lib/posts/queries.ts`

Criterios de aceitacao:

- E possivel identificar rapidamente posts incompletos.
- E possivel filtrar proximos posts por semana/mes.
- E possivel perceber porque um cartao esta bloqueado sem abrir o editor.
- Acoes feitas na Administracao atualizam o mesmo estado usado no Calendario.

Riscos:

- Se houver muitos posts, sera preciso paginacao ou queries mais especificas.
- Acoes rapidas precisam de confirmacoes suficientes para evitar erro humano.

## Fase 7 — Aprovados e exportacao

Estado: implementada com export Word `.doc`; refinamento de mesa de entrega aplicado.

Objetivo: preparar conteudo aprovado para entrega, publicacao ou arquivo.

Entregaveis:

- Lista de posts aprovados/agendados.
- Filtros por estado, periodo, conta, plataforma e tipo.
- Indicadores superiores: entregaveis visiveis, aprovados, agendados e com PNG.
- Corpo final renderizado por template.
- Metadados de aprovacao de corpo e imagem.
- Link para imagem PNG.
- Export individual e em lote para Word compativel `.doc`, com indice numerado no lote.
- Copia rapida do texto final para colar em redes sociais, email ou documentos.
- Pacote de entrega copiavel com metadados, estado, link do PNG e texto final.
- Checklist de entrega por post: texto renderizado, corpo aprovado, imagem
  aprovada, PNG disponivel, agendamento e pronto para entrega.

Areas principais:

- `app/(dashboard)/aprovados/page.tsx`
- `app/(dashboard)/aprovados/_components/approved-client.tsx`
- `lib/templates/render.ts`

Criterios de aceitacao:

- Apenas posts verdes/azuis aparecem como aprovados.
- O texto exportado corresponde ao preview renderizado.
- Export em lote agrupa posts de forma legivel.
- O utilizador percebe rapidamente que materiais ja tem corpo, imagem e agendamento final.
- O texto final pode ser copiado sem depender do ficheiro Word.
- O pacote de entrega pode ser copiado para enviar a outra pessoa ou arquivar.

Riscos:

- `.doc` HTML-compativel nao e o mesmo que `.docx` nativo.
- Export profissional pode exigir cabecalho, tabelas, imagens incorporadas e
  estilos proprios.

## Fase 8 — Notificacoes e rotina

Estado: implementada como automacoes server-side iniciais; refinamento de rotina aplicado.

Objetivo: ajudar a manter a cadencia editorial sem depender de memoria.

Entregaveis:

- Verificacao semanal de posts incompletos.
- Lembretes mensais para conteudos recorrentes.
- Registro em tabela `notifications`.
- Envio opcional via Resend.
- Protecao opcional por `NOTIFICATIONS_CRON_SECRET`.
- Destinatario global opcional por `NOTIFICATIONS_TO_EMAIL`.
- Fallback para email do responsavel do cartao.
- Mensagens com motivo, janela temporal e link para Administracao.
- Rotas aceitam GET e POST para facilitar teste manual e cron.

Areas principais:

- `app/api/notifications/friday-check/route.ts`
- `app/api/notifications/monthly-check/route.ts`
- `lib/notifications/`
- `supabase/schema.sql`

Criterios de aceitacao:

- Sem Resend configurado, a notificacao e registrada sem quebrar a rota.
- Com Resend configurado, email e enviado.
- A mesma notificacao nao e duplicada no mesmo dia.
- O alerta deixa claro porque o cartao exige atencao.

Riscos:

- Regras de notificacao ainda estao fixas no codigo.
- Pode ser necessario painel para configurar regras pela UI.
- Cron real depende de deploy ou servico externo.

## Fase 9 — Seguranca, auth e dados reais

Estado: fundacao opcional de auth implementada; RLS por projeto ainda pendente.

Objetivo: preparar a ferramenta para uso real continuo e seguro.

Entregaveis:

- Login pessoal com Supabase Auth.
- Modo opcional `AUTH_REQUIRED=true` para proteger o dashboard.
- Pagina `/login` com email/password.
- Botao de logout no dashboard quando auth esta ativo.
- Remocao gradual do uso amplo de service role.
- Policies RLS por utilizador/projeto.
- Storage protegido por projeto.
- Separacao clara de ambiente local e producao.

Areas principais:

- `lib/supabase/server.ts`
- `lib/supabase/client.ts`
- `supabase/schema.sql`
- `app/(dashboard)/layout.tsx`
- Server actions que hoje usam service role.

Criterios de aceitacao:

- Utilizador nao autenticado nao acessa dados privados.
- Com `AUTH_REQUIRED=false`, o modo pessoal aberto continua a funcionar.
- Com `AUTH_REQUIRED=true`, `/inicio` redireciona para `/login` sem sessao.
- Cada query respeita o projeto/utilizador ativo.
- Service role fica restrita a rotas administrativas realmente necessarias.

Riscos:

- Migrar auth depois de haver muitos dados pode exigir cuidado.
- RLS mal configurado pode bloquear a app ou expor dados.
- A fase atual protege a entrada da UI, mas ainda nao substitui todas as queries
  service-role por queries com sessao de utilizador.

## Fase 10 — Ambiente real, localhost e deploy

Estado: bloqueada nesta sandbox por rede/porta, mas preparada por scripts,
documentacao e pacote exportavel.

Objetivo: validar a ferramenta com Next.js, Supabase, IA e Storage reais.

Entregaveis:

- `node_modules` instalado.
- `.env.local` preenchido.
- Schema e seeds aplicados no Supabase.
- `typecheck` sem erros.
- App real aberta em `http://127.0.0.1:3000`.
- Pacote exportavel `personal-marketing-studio-current.tar.gz`.
- Guia rapido `USAR_AGORA.md`.
- Deploy em Vercel quando a app local estiver validada.

Areas principais:

- `package.json`
- `.env.local.example`
- `LOCALHOST.md`
- `SETUP.md`
- `start-app.command`
- `export-project.command`
- `USAR_AGORA.md`
- `diagnose-localhost.command`

Criterios de aceitacao:

- `npm install` ou `pnpm install` conclui.
- `npm run typecheck` passa.
- `npm run dev:local` abre a app real.
- Supabase retorna dados seedados.
- Upload PNG funciona no bucket `post-images`.
- O projeto pode ser exportado sem `.git`, `.env.local`, `node_modules` ou
  artefactos antigos.

Riscos:

- A sandbox atual bloqueia registry npm e servidores locais.
- O Mac pode ter DNS, VPN, proxy ou permissao a impedir a ligacao.
- Sem app real, alguns erros TypeScript/runtime so aparecem mais tarde.

## Ordem recomendada de execucao

1. Consolidar Fase 1 e Fase 2 na documentacao e preview.
2. Rever o fluxo principal do Calendario, Editor e IA como uma unica jornada.
3. Melhorar a UI do preview estatico para refletir a forma final desejada.
4. Assim que o ambiente permitir, instalar dependencias e correr typecheck.
5. Validar Supabase real com schema, seeds, posts e uploads.
6. Refinar exportacao e pipeline.
7. Implementar auth/RLS antes de uso continuo com dados sensiveis.
8. Preparar deploy e automacoes reais.

## Proxima decisao de produto

A proxima decisao importante e escolher qual experiencia deve ficar mais forte
primeiro:

- Calendario como painel diario de trabalho.
- Editor/IA como area mais refinada de criacao.
- Aprovados/export como area de entrega profissional.
- Auth/local/deploy como estabilizacao tecnica.
