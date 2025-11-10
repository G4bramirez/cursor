-- Script para criar a tabela de usuários no Supabase
-- Execute este script no SQL Editor do Supabase Dashboard

CREATE TABLE IF NOT EXISTS usuarios (
  id BIGSERIAL PRIMARY KEY,
  nome TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  senha TEXT NOT NULL,
  criado_em TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Índice para busca por email (melhora performance)
CREATE INDEX IF NOT EXISTS idx_usuarios_email ON usuarios(email);

-- Comentários nas colunas
COMMENT ON TABLE usuarios IS 'Tabela de usuários do sistema';
COMMENT ON COLUMN usuarios.id IS 'ID único do usuário';
COMMENT ON COLUMN usuarios.nome IS 'Nome completo do usuário';
COMMENT ON COLUMN usuarios.email IS 'E-mail do usuário (único)';
COMMENT ON COLUMN usuarios.senha IS 'Senha criptografada do usuário';
COMMENT ON COLUMN usuarios.criado_em IS 'Data e hora de criação do registro';

-- Habilitar Row Level Security (RLS) - opcional
-- ALTER TABLE usuarios ENABLE ROW LEVEL SECURITY;

-- Política para service_role (permitir todas as operações)
-- CREATE POLICY "Service role pode fazer tudo" ON usuarios
--   FOR ALL
--   TO service_role
--   USING (true)
--   WITH CHECK (true);




