# Usar agora

Este ficheiro resume o caminho mais rapido para usar/exportar a ferramenta no
estado atual.

Se nao quiser lidar com comandos, abra primeiro:

```txt
0_COMECE_AQUI.md
```

## 1. Ver a previa imediatamente

Sem instalar dependencias:

```txt
PREVIEW.html
```

Ou duplo clique em:

```txt
abrir-preview.command
```

## 2. Exportar o projeto atual

Duplo clique em:

```txt
export-project.command
```

Isto cria:

```txt
personal-marketing-studio-current.tar.gz
personal-marketing-studio-current.zip
```

O pacote exclui `.git`, `node_modules`, `.next`, `.env.local` e artefactos
antigos. Pode ser extraido noutro local com:

```bash
tar -xzf personal-marketing-studio-current.tar.gz
```

No Finder, tambem pode abrir o `.zip` com duplo clique.

## 3. Arrancar a app real

Duplo clique em:

```txt
start-app.command
```

O script verifica Node/npm, testa a registry do npm, instala dependencias, cria
`.env.local` se ainda faltar, corre typecheck e depois arranca o Next.js em:

```txt
http://127.0.0.1:3000
```

Se a instalacao falhar com `ENOTFOUND registry.npmjs.org`, o bloqueio e rede,
DNS, VPN ou proxy. Nesse caso, a previa estatica continua disponivel, mas a app
real so abre quando `npm install` conseguir terminar.

Para diagnostico com janela explicativa:

```txt
diagnose-localhost.command
```

## 4. Minimo para ficar usavel com dados reais

1. Criar projeto Supabase.
2. Duplo clique em `5_COPIAR_SQL_SUPABASE.command`.
3. Colar no Supabase SQL Editor e clicar em `Run`.
4. Preencher `.env.local`.
5. Correr `start-app.command`.

Para proteger a entrada com login, criar um utilizador em Supabase Auth e mudar:

```txt
AUTH_REQUIRED=true
```

## 5. Usar sem localhost

Se o localhost continuar a falhar, o caminho mais rapido e deploy. Veja:

```txt
DEPLOY.md
```

Depois de publicar, valide:

```txt
/api/health
```

## 6. Usar ChatGPT sem API

No editor do Calendario:

1. Preencha conta, tipo, notas e campos principais.
2. Clique em `Copiar prompt para ChatGPT`.
3. Cole no ChatGPT.
4. Copie a resposta JSON do ChatGPT.
5. Cole em `Resposta do ChatGPT`.
6. Clique em `Aplicar resposta ao cartao`.

Assim pode usar a sua conta ChatGPT sem pagar outra API.
