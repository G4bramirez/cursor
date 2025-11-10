# 📖 Instruções Rápidas de Uso

## 🚀 Início Rápido

### 1. Instalar Dependências
```bash
npm install
```

Este comando instala automaticamente as dependências de todos os workspaces (backend e frontend) do monorepo.

### 2. Configurar Backend
```bash
cd backend
cp env.example .env
```

O arquivo `.env` já está configurado com as chaves do Supabase.

### 3. Configurar Tabela no Supabase
1. Acesse o Dashboard do Supabase: https://supabase.com/dashboard
2. Vá para SQL Editor
3. Execute o script `backend/supabase-setup.sql` para criar a tabela `usuarios`

### 4. Executar o Projeto

**Terminal 1 - Backend:**
```bash
npm run dev:backend
```

**Terminal 2 - Frontend:**
```bash
npm run dev:frontend
```

### 5. Acessar a Aplicação
Abra seu navegador em: `http://localhost:3000`

## ✅ Testando a Aplicação

1. **Cadastro:**
   - Clique em "Cadastre-se"
   - Preencha nome, email e senha (mínimo 6 caracteres)
   - Clique em "Cadastrar"

2. **Login:**
   - Use o email e senha cadastrados
   - Clique em "Entrar"

3. **Dashboard:**
   - Veja suas informações de usuário
   - Clique em "Sair" para fazer logout

## 🔧 Solução de Problemas

### Erro: "Cannot find module"
Execute novamente: `npm install` na raiz do projeto

### Erro: "Port already in use"
Altere a porta no arquivo `.env` (backend) ou `vite.config.ts` (frontend)

### Banco de dados não criado
Execute o script SQL `backend/supabase-setup.sql` no SQL Editor do Supabase Dashboard para criar a tabela `usuarios`.

### Erro de conexão com Supabase
Verifique se as variáveis de ambiente `SUPABASE_URL` e `SUPABASE_SERVICE_ROLE_KEY` estão corretas no arquivo `.env`.

## 📝 Notas Importantes

- O banco de dados está hospedado no **Supabase** (PostgreSQL na nuvem)
- A tabela `usuarios` precisa ser criada no Supabase antes de usar a aplicação
- Execute o script `backend/supabase-setup.sql` no SQL Editor do Supabase Dashboard
- O token JWT é salvo no localStorage do navegador
- As chaves do Supabase já estão configuradas no arquivo `env.example`
- O `SUPABASE_SERVICE_ROLE_KEY` tem privilégios administrativos - mantenha seguro!

