# Foca — esqueleto do projeto

## O que já está feito
- Página inicial
- Registo de conta (`/registo`)
- Login (`/login`)
- Dashboard protegido (`/dashboard`) — só acessível depois de login
- Ligação ao Supabase configurada
- SQL pronto para criar as tabelas de disciplinas e horário

## O que falta (próximos passos)
- Ecrã de "adicionar disciplina" (formulário simples ligado à tabela `subjects`)
- Ecrã de "marcar disponibilidade"
- Lógica do gerador de horário
- Visualização do horário gerado

## Como pôr a correr no teu computador

1. **Instalar dependências**
   ```
   npm install
   ```

2. **Configurar o Supabase**
   - Vai ao teu projeto no Supabase → `Settings` → `API`
   - Copia `Project URL` e a chave `anon public`
   - Copia o ficheiro `.env.local.example` para `.env.local`
   - Cola os valores nas variáveis

3. **Criar as tabelas na base de dados**
   - No Supabase, vai a `SQL Editor` → `New query`
   - Cola o conteúdo do ficheiro `supabase-setup.sql`
   - Clica em `Run`

4. **Correr o projeto localmente**
   ```
   npm run dev
   ```
   Abre `http://localhost:3000`

5. **Publicar no Vercel**
   - Envia este projeto para um repositório no GitHub
   - No Vercel, `New Project` → importa o repositório
   - Nas definições do projeto, em `Environment Variables`, mete as mesmas duas variáveis do `.env.local`
   - Deploy

## Estrutura de pastas
```
app/
  page.tsx              → página inicial
  registo/page.tsx       → criar conta
  login/page.tsx         → entrar
  dashboard/page.tsx      → painel do utilizador (protegido)
lib/supabase/
  client.ts              → ligação Supabase no browser
  server.ts              → ligação Supabase no servidor
middleware.ts             → mantém a sessão do utilizador ativa
supabase-setup.sql        → tabelas da base de dados
```
