import express from 'express';
import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import { createUser, getUserByEmail, getUserById } from '../database';

const router = express.Router();
const JWT_SECRET = process.env.JWT_SECRET || 'secret_jwt_token_mude_em_producao';

// Rota de cadastro
router.post('/cadastro', async (req, res) => {
  try {
    const { nome, email, senha } = req.body;

    // Validações
    if (!nome || !email || !senha) {
      return res.status(400).json({ 
        erro: 'Por favor, preencha todos os campos (nome, email, senha)' 
      });
    }

    if (senha.length < 6) {
      return res.status(400).json({ 
        erro: 'A senha deve ter pelo menos 6 caracteres' 
      });
    }

    // Verificar se o email já existe
    const usuarioExistente = await getUserByEmail(email);
    if (usuarioExistente) {
      return res.status(400).json({ 
        erro: 'Este email já está cadastrado' 
      });
    }

    // Criar usuário
    const userId = await createUser(nome, email, senha);

    // Gerar token JWT
    const token = jwt.sign({ userId }, JWT_SECRET, { expiresIn: '7d' });

    res.status(201).json({
      mensagem: 'Usuário cadastrado com sucesso!',
      token,
      usuario: {
        id: userId,
        nome,
        email
      }
    });
  } catch (error) {
    console.error('Erro no cadastro:', error);
    res.status(500).json({ erro: 'Erro interno do servidor' });
  }
});

// Rota de login
router.post('/login', async (req, res) => {
  try {
    const { email, senha } = req.body;

    // Validações
    if (!email || !senha) {
      return res.status(400).json({ 
        erro: 'Por favor, preencha email e senha' 
      });
    }

    // Buscar usuário
    const usuario = await getUserByEmail(email);
    if (!usuario) {
      return res.status(401).json({ 
        erro: 'Email ou senha incorretos' 
      });
    }

    // Verificar senha
    const senhaValida = await bcrypt.compare(senha, usuario.senha);
    if (!senhaValida) {
      return res.status(401).json({ 
        erro: 'Email ou senha incorretos' 
      });
    }

    // Gerar token JWT
    const token = jwt.sign({ userId: usuario.id }, JWT_SECRET, { expiresIn: '7d' });

    res.json({
      mensagem: 'Login realizado com sucesso!',
      token,
      usuario: {
        id: usuario.id,
        nome: usuario.nome,
        email: usuario.email
      }
    });
  } catch (error) {
    console.error('Erro no login:', error);
    res.status(500).json({ erro: 'Erro interno do servidor' });
  }
});

// Middleware de autenticação
export const authenticateToken = (req: express.Request, res: express.Response, next: express.NextFunction) => {
  const authHeader = req.headers['authorization'];
  const token = authHeader && authHeader.split(' ')[1];

  if (!token) {
    return res.status(401).json({ erro: 'Token de acesso não fornecido' });
  }

  jwt.verify(token, JWT_SECRET, async (err: any, decoded: any) => {
    if (err) {
      return res.status(403).json({ erro: 'Token inválido ou expirado' });
    }

    const usuario = await getUserById(decoded.userId);
    if (!usuario) {
      return res.status(404).json({ erro: 'Usuário não encontrado' });
    }

    (req as any).user = usuario;
    next();
  });
};

// Rota para obter dados do usuário autenticado
router.get('/me', authenticateToken, async (req, res) => {
  try {
    const user = (req as any).user;
    res.json({
      usuario: {
        id: user.id,
        nome: user.nome,
        email: user.email,
        criado_em: user.criado_em
      }
    });
  } catch (error) {
    console.error('Erro ao obter dados do usuário:', error);
    res.status(500).json({ erro: 'Erro interno do servidor' });
  }
});

export default router;




