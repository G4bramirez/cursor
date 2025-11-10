# 🚀 Configuração do Supabase

## 📋 Passos para Configurar

### 1. Criar Tabela no Supabase

1. Acesse o Dashboard do Supabase: https://supabase.com/dashboard
2. Selecione seu projeto (ou crie um novo)
3. Vá para **SQL Editor** no menu lateral
4. Clique em **New Query**
5. Copie e cole o conteúdo do arquivo `supabase-setup.sql`
6. Clique em **Run** para executar o script

### 2. Verificar Tabela Criada

1. Vá para **Table Editor** no menu lateral
2. Você deve ver a tabela `usuarios` criada
3. A tabela deve ter as colunas:
   - `id` (BIGSERIAL, PRIMARY KEY)
   - `nome` (TEXT, NOT NULL)
   - `email` (TEXT, NOT NULL, UNIQUE)
   - `senha` (TEXT, NOT NULL)
   - `criado_em` (TIMESTAMP WITH TIME ZONE)

### 3. Configurar Variáveis de Ambiente

As variáveis de ambiente já estão configuradas no arquivo `env.example`:
- `SUPABASE_URL` - URL do projeto Supabase
- `SUPABASE_SERVICE_ROLE_KEY` - Chave de serviço (tem privilégios administrativos)
- `SUPABASE_ANON_KEY` - Chave anônima (para uso no frontend, se necessário)

### 4. Testar Conexão

Após configurar, execute o backend:
```bash
cd backend
npm run dev
```

Você deve ver a mensagem: `✅ Banco de dados Supabase conectado com sucesso!`

## 🔒 Segurança

- **NUNCA** exponha a `SUPABASE_SERVICE_ROLE_KEY` publicamente
- A chave de serviço tem privilégios administrativos completos
- Use a chave anônima (`SUPABASE_ANON_KEY`) no frontend, se necessário
- Configure Row Level Security (RLS) no Supabase para maior segurança

## 📝 Notas

- O banco de dados é PostgreSQL hospedado na nuvem
- A tabela é criada manualmente via SQL (não é automática)
- O índice no campo `email` melhora a performance das buscas
- O campo `criado_em` é preenchido automaticamente com a data/hora atual




