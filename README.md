# Sistema Web Completo - Cadastro e Login

Sistema web completo demonstrando como construir uma aplicação fullstack com frontend, backend e banco de dados utilizando tecnologias modernas e acessíveis.

## 🚀 Tecnologias Utilizadas

### Backend
- **Node.js** - Runtime JavaScript
- **Express** - Framework web
- **TypeScript** - Tipagem estática
- **Supabase** - Banco de dados PostgreSQL na nuvem
- **JWT** - Autenticação
- **bcryptjs** - Criptografia de senhas

### Frontend
- **React** - Biblioteca JavaScript
- **TypeScript** - Tipagem estática
- **Vite** - Build tool
- **React Router** - Roteamento
- **Axios** - Cliente HTTP

## 📁 Estrutura do Projeto (Monorepo)

Este projeto utiliza **npm workspaces** para gerenciar backend e frontend em um único repositório.

```
.
├── backend/          # @sistema-web/backend - API REST
│   ├── src/
│   │   ├── server.ts      # Servidor Express
│   │   ├── database.ts    # Configuração do banco
│   │   └── routes/
│   │       └── auth.ts    # Rotas de autenticação
│   ├── package.json
│   └── ...
├── frontend/         # @sistema-web/frontend - Aplicação React
│   ├── src/
│   │   ├── pages/         # Páginas da aplicação
│   │   ├── components/    # Componentes React
│   │   ├── contexts/      # Context API
│   │   └── services/      # Serviços API
│   ├── package.json
│   └── ...
├── package.json      # Workspace root
├── .npmrc            # Configurações do npm
└── README.md
```

📦 **Veja [MONOREPO.md](./MONOREPO.md) para mais detalhes sobre a estrutura do monorepo.**

## 🛠️ Instalação

### Pré-requisitos
- Node.js (versão 18 ou superior)
- npm ou yarn

### Passo a passo

1. **Clone o repositório ou navegue até a pasta do projeto**

2. **Instale as dependências (monorepo):**
   ```bash
   npm install
   ```
   
   Este comando instala automaticamente as dependências de todos os workspaces (backend e frontend).

3. **Configure as variáveis de ambiente do backend:**
   ```bash
   cd backend
   cp env.example .env
   ```
   
   O arquivo `.env` já está configurado com as chaves do Supabase. As variáveis incluem:
   - `PORT` - Porta do servidor (padrão: 3001)
   - `JWT_SECRET` - Secret para JWT
   - `NODE_ENV` - Ambiente (development/production)
   - `SUPABASE_URL` - URL do projeto Supabase
   - `SUPABASE_SERVICE_ROLE_KEY` - Chave de serviço do Supabase
   - `SUPABASE_ANON_KEY` - Chave anônima do Supabase

4. **Configure a tabela no Supabase:**
   - Acesse o Dashboard do Supabase: https://supabase.com/dashboard
   - Vá para SQL Editor
   - Execute o script `backend/supabase-setup.sql` para criar a tabela `usuarios`
   - Ou copie e cole o conteúdo do arquivo no SQL Editor

## 🚀 Executando o Projeto

### Desenvolvimento

**Terminal 1 - Backend:**
```bash
npm run dev:backend
```

**Terminal 2 - Frontend:**
```bash
npm run dev:frontend
```

Ou execute ambos simultaneamente em terminais separados.

O backend estará rodando em `http://localhost:3001`
O frontend estará rodando em `http://localhost:3000`

### Produção

**Build de todos os workspaces:**
```bash
npm run build
```

**Executar em produção:**
```bash
# Backend
npm run start:backend

# Frontend (em outro terminal)
npm run start:frontend
```

## 📋 Funcionalidades

### ✅ Cadastro de Usuário
- Validação de campos (nome, email, senha)
- Verificação de email único
- Criptografia de senha com bcrypt
- Geração de token JWT

### ✅ Login
- Autenticação com email e senha
- Validação de credenciais
- Geração de token JWT
- Redirecionamento para dashboard

### ✅ Dashboard
- Exibição dos dados do usuário logado
- Proteção de rotas
- Logout

## 🔐 Segurança

- Senhas criptografadas com bcrypt (10 rounds)
- Tokens JWT com expiração de 7 dias
- Validação de dados no backend
- Proteção de rotas no frontend
- CORS configurado

## 🎨 Interface

A interface foi desenvolvida com:
- Design moderno e responsivo
- Gradientes e sombras
- Feedback visual de erros
- Loading states
- Animações suaves

## 📝 API Endpoints

### POST `/api/auth/cadastro`
Cadastra um novo usuário

**Body:**
```json
{
  "nome": "João Silva",
  "email": "joao@email.com",
  "senha": "senha123"
}
```

### POST `/api/auth/login`
Realiza login

**Body:**
```json
{
  "email": "joao@email.com",
  "senha": "senha123"
}
```

### GET `/api/auth/me`
Obtém dados do usuário autenticado

**Headers:**
```
Authorization: Bearer <token>
```

### GET `/api/health`
Verifica se o servidor está funcionando

## 🧪 Testando

1. **Certifique-se de que a tabela foi criada no Supabase:**
   - Execute o script `backend/supabase-setup.sql` no SQL Editor do Supabase
   
2. **Inicie o backend e frontend:**
   - Backend: `npm run dev:backend`
   - Frontend: `npm run dev:frontend`

3. **Teste a aplicação:**
   - Acesse `http://localhost:3000`
   - Clique em "Cadastre-se"
   - Preencha os dados e cadastre-se
   - Faça login com as credenciais criadas
   - Acesse o dashboard com suas informações

## 🔧 Solução de Problemas

### Erro: "Tabela usuarios não encontrada"
Execute o script SQL `backend/supabase-setup.sql` no SQL Editor do Supabase Dashboard.

### Erro: "Cannot find module @supabase/supabase-js"
Execute: `cd backend && npm install`

### Erro de conexão com Supabase
Verifique se as variáveis de ambiente `SUPABASE_URL` e `SUPABASE_SERVICE_ROLE_KEY` estão corretas no arquivo `.env`.

### Erro: "Port already in use"
Altere a porta no arquivo `.env` (backend) ou `vite.config.ts` (frontend)

## 📦 Monorepo

Este projeto utiliza **npm workspaces** para gerenciar backend e frontend em um único repositório.

### Vantagens
- ✅ Gerenciamento centralizado de dependências
- ✅ Instalação rápida com um único comando
- ✅ Scripts compartilhados e organizados
- ✅ Versionamento unificado
- ✅ Desenvolvimento simplificado

### Comandos Principais
```bash
# Instalar todas as dependências
npm install

# Executar backend
npm run dev:backend

# Executar frontend
npm run dev:frontend

# Build de todos os workspaces
npm run build
```

📖 **Para mais detalhes, consulte [MONOREPO.md](./MONOREPO.md)**

## 📝 Notas Importantes

- Este projeto está configurado como **monorepo** usando npm workspaces
- O banco de dados está hospedado no **Supabase** (PostgreSQL na nuvem)
- A tabela `usuarios` precisa ser criada no Supabase antes de usar a aplicação
- Execute o script `backend/supabase-setup.sql` no SQL Editor do Supabase Dashboard
- O token JWT é salvo no localStorage do navegador
- As chaves do Supabase já estão configuradas no arquivo `env.example`
- Em produção, sempre use variáveis de ambiente seguras e não exponha as chaves
- O `SUPABASE_SERVICE_ROLE_KEY` tem privilégios administrativos - mantenha seguro!

## 📚 Próximos Passos

Algumas melhorias que podem ser implementadas:
- Validação de email mais robusta
- Recuperação de senha
- Atualização de perfil
- Upload de foto de perfil
- Refresh token
- Testes automatizados
- Deploy em produção

## 🤝 Contribuindo

Este é um projeto educacional. Sinta-se à vontade para fazer fork e melhorias!

## 📄 Licença

ISC

---

Desenvolvido com ❤️ para demonstração prática de desenvolvimento web fullstack

