# Aplicar Supabase

O localhost ja abriu. O erro atual significa que as tabelas ainda nao existem no
Supabase.

## Passo simples

1. Duplo clique em:

```txt
5_COPIAR_SQL_SUPABASE.command
```

2. Abra o Supabase:

```txt
https://supabase.com/dashboard/project/wipvduzosuxjsfoewbrf/sql
```

3. Clique em `New query`.

4. Cole com `Cmd+V`.

5. Clique em `Run`.

6. Quando terminar, volte a correr:

```txt
3_TENTAR_APP_REAL.command
```

## O que este SQL faz

- Cria as tabelas da ferramenta.
- Cria os tipos internos.
- Ativa RLS.
- Cria o bucket `post-images`.
- Insere os dados iniciais: projeto, contas, tipos de post e templates.

O ficheiro usado e:

```txt
supabase/setup.sql
```
