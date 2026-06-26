# Auditoria contra o prompt original

Data: 2026-05-10

## Intencao original

A especificacao original descreve uma plataforma de gestao de marketing para MAAB
e contas Connect, com setup guiado, calendario editorial, pipeline de aprovacao,
exportacao e IA Criativa.

Depois da conversa, a direcao foi ajustada: a ferramenta deve continuar a
suportar MAAB/Connect como defaults, mas o produto principal e uma ferramenta
pessoal de marketing, extensivel para novas marcas, contas e formatos.

## O que ja esta alinhado

- Stack principal: Next.js 14, TypeScript, Supabase, Tailwind e componentes UI.
- Supabase com tabelas principais: projects, accounts, account_platforms,
  post_types, post_templates, posts e notifications.
- Início com mood board operacional; Configurações concentra projeto, contas,
  tipos e templates depois do setup inicial.
- Defaults MAAB, ConnectTextile, ConnectF&B e ConnectIndustry.
- Calendario com criacao/edicao de cartoes, upload PNG, estados vermelho,
  amarelo, verde e azul.
- Editor com campos estruturados, preview por template e IA Criativa dentro do
  fluxo do cartao.
- Administracao com pipeline por estado e filtros.
- Aprovados com posts verdes/azuis, filtros, copia de texto, pacote de entrega,
  PNG e export Word.
- IA com Anthropic opcional e modo manual ChatGPT sem API.
- Notificacoes server-side iniciais para verificacoes semanais/mensais.
- Dark mode e layout responsivo.

## Divergencias conscientes

- O nome visual foi reposicionado para Personal Marketing Studio. A base ainda
  guarda MAAB/Connect como dados iniciais.
- A conta ChatGPT nao pode ser conectada diretamente como se fosse API. O fluxo
  alternativo implementado copia prompt e cola resposta JSON.
- O export atual e Word compativel `.doc` via HTML. A especificacao pede DOCX;
  DOCX nativo fica como refinamento futuro.
- A app ainda usa service role no servidor para o modo pessoal local. Auth/RLS
  granular por utilizador ainda precisa de endurecimento antes de producao.
- A IA Criativa existe mais forte dentro do editor do Calendario do que como
  pagina independente completa.

## Lacunas importantes

- Vista semanal/mensal real de calendario foi iniciada com blocos por dia e
  cartoes coloridos por estado; ainda pode ganhar drag/drop e densidade visual.
- Editor ainda nao tem rich text/bold real nem sugestao visual de nomes a negrito.
- In-app alerts de notificacao ainda nao aparecem na navegacao.
- Aprovados ainda nao tem selecao multipla com zip de DOC/PNG.
- IA Criativa ainda nao busca e resume URL automaticamente.
- Deploy Vercel/GitHub ainda precisa ser finalizado com segredos seguros.

## Refinamento aplicado nesta auditoria

- A definicao de "corpo completo" foi endurecida:
  - titulo;
  - 3 paragrafos;
  - CTA;
  - hashtags;
  - link quando o tipo exige;
  - titulo FR e 3 paragrafos FR para contas bilingues.
- A aprovacao de corpo agora e bloqueada se estes campos estiverem em falta.
- O status automatico no SQL foi atualizado para usar corpo completo antes de
  mover um cartao para amarelo.
- Os exemplos iniciais foram ajustados para nascerem completos.

## Proximos refinamentos recomendados

1. Aplicar o SQL atualizado no Supabase usando `5_COPIAR_SQL_SUPABASE.command`.
2. Refinar o Calendario com drag/drop entre dias e criacao rapida por bloco.
3. Adicionar selecao multipla em Aprovados e exportacao em lote mais robusta.
4. Criar alertas in-app para notificacoes pendentes na navegacao.
5. Evoluir a pagina IA Criativa para criar/anexar conteudo a cartoes existentes.
6. Preparar auth/RLS e deploy em Vercel antes de uso com dados sensiveis.
