# 🚀 Guia de Configuração Rápida

## Passo a Passo para Começar

### 1. Pré-requisitos
- Node.js 18+ instalado
- npm 9+ instalado
- Conta no Supabase (gratuita)

### 2. Clone e Instale
```bash
# Clone o repositório (ou navegue até a pasta)
cd sistema-web-completo

# Instale todas as dependências (monorepo)
npm install
```

### 3. Configure o Backend
```bash
# Crie o arquivo .env
cd backend
cp env.example .env
```

O arquivo `.env` já contém as chaves do Supabase configuradas.

### 4. Configure o Supabase
1. Acesse https://supabase.com/dashboard
2. Vá para **SQL Editor**
3. Copie o conteúdo de `backend/supabase-setup.sql`
4. Cole e execute no SQL Editor
5. Verifique se a tabela `usuarios` foi criada em **Table Editor**

### 5. Execute o Projeto

**Terminal 1 - Backend:**
```bash
npm run dev:backend
```

**Terminal 2 - Frontend:**
```bash
npm run dev:frontend
```

### 6. Acesse a Aplicação
Abra seu navegador em: `http://localhost:3000`

## ✅ Verificação

### Backend está funcionando?
Acesse: `http://localhost:3001/api/health`
Deve retornar: `{"status":"ok","message":"Servidor está funcionando!"}`

### Frontend está funcionando?
Acesse: `http://localhost:3000`
Deve mostrar a página de login

### Banco de dados está conectado?
Verifique no terminal do backend. Deve aparecer:
```
✅ Banco de dados Supabase conectado com sucesso!
🚀 Servidor rodando na porta 3001
```

## 🔧 Problemas Comuns

### Erro: "Tabela usuarios não encontrada"
- Execute o script SQL no Supabase Dashboard
- Verifique se você está no projeto correto do Supabase

### Erro: "Cannot find module"
- Execute `npm install` na raiz do projeto
- Verifique se os workspaces estão configurados corretamente

### Erro: "Port already in use"
- Altere a porta no arquivo `backend/.env` (PORT=3001)
- Ou altere no `frontend/vite.config.ts` (port: 3000)

### Erro de conexão com Supabase
- Verifique as variáveis `SUPABASE_URL` e `SUPABASE_SERVICE_ROLE_KEY` no `.env`
- Certifique-se de que as chaves estão corretas

## 📚 Documentação Adicional

- [README.md](./README.md) - Documentação completa
- [MONOREPO.md](./MONOREPO.md) - Guia do monorepo
- [INSTRUCOES.md](./INSTRUCOES.md) - Instruções rápidas
- [backend/SUPABASE_SETUP.md](./backend/SUPABASE_SETUP.md) - Configuração do Supabase

## 🎯 Próximos Passos

1. ✅ Configure o Supabase
2. ✅ Execute o projeto
3. ✅ Teste o cadastro e login
4. ✅ Explore o código
5. ✅ Customize conforme necessário

---

**Pronto! Seu sistema está configurado e funcionando! 🎉**




