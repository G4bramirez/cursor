import { createClient } from '@supabase/supabase-js';
import bcrypt from 'bcryptjs';

const supabaseUrl = process.env.SUPABASE_URL || '';
const supabaseServiceKey = process.env.SUPABASE_SERVICE_ROLE_KEY || '';

// Cliente Supabase com service_role para operações administrativas
const supabase = createClient(supabaseUrl, supabaseServiceKey, {
  auth: {
    autoRefreshToken: false,
    persistSession: false
  }
});

export interface User {
  id: number;
  nome: string;
  email: string;
  senha: string;
  criado_em: string;
}

// Inicializar banco de dados - verificar conexão com Supabase
export const initDatabase = async (): Promise<void> => {
  try {
    // Testar conexão com Supabase - tentar fazer uma query simples
    const { error } = await supabase.from('usuarios').select('id').limit(1);
    
    if (error) {
      // Se a tabela não existir, mostrar instruções
      if (error.code === '42P01' || error.message.includes('does not exist')) {
        console.log('⚠️  Tabela usuarios não encontrada.');
        console.log('📝 Execute o script SQL no Supabase Dashboard:');
        console.log('   Arquivo: backend/supabase-setup.sql');
        console.log('   Ou veja as instruções em: backend/SUPABASE_SETUP.md');
      }
      throw new Error(`Erro ao conectar com Supabase: ${error.message}`);
    }
    
    console.log('✅ Banco de dados Supabase conectado com sucesso!');
  } catch (error: any) {
    console.error('❌ Erro ao inicializar banco de dados:', error.message);
    throw error;
  }
};

export const createUser = async (nome: string, email: string, senha: string): Promise<number> => {
  const hashedPassword = await bcrypt.hash(senha, 10);
  
  const { data, error } = await supabase
    .from('usuarios')
    .insert([
      {
        nome,
        email,
        senha: hashedPassword
      }
    ])
    .select('id')
    .single();

  if (error) {
    throw new Error(error.message);
  }

  return data.id;
};

export const getUserByEmail = async (email: string): Promise<User | undefined> => {
  const { data, error } = await supabase
    .from('usuarios')
    .select('*')
    .eq('email', email)
    .single();

  if (error) {
    if (error.code === 'PGRST116') {
      // Nenhum registro encontrado
      return undefined;
    }
    throw new Error(error.message);
  }

  return data as User;
};

export const getUserById = async (id: number): Promise<User | undefined> => {
  const { data, error } = await supabase
    .from('usuarios')
    .select('id, nome, email, criado_em')
    .eq('id', id)
    .single();

  if (error) {
    if (error.code === 'PGRST116') {
      // Nenhum registro encontrado
      return undefined;
    }
    throw new Error(error.message);
  }

  return data as User;
};

export default supabase;
