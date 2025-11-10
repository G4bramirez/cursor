# 📦 Monorepo - Sistema Web Completo

Este projeto está configurado como um **monorepo** usando **npm workspaces**. Isso permite gerenciar múltiplos pacotes (backend e frontend) em um único repositório.

## 🏗️ Estrutura do Monorepo

```
sistema-web-completo/
├── backend/          # @sistema-web/backend
│   ├── src/
│   ├── package.json
│   └── ...
├── frontend/         # @sistema-web/frontend
│   ├── src/
│   ├── package.json
│   └── ...
├── package.json      # Workspace root
├── .npmrc            # Configurações do npm
└── README.md
```

## ✨ Vantagens do Monorepo

1. **Gerenciamento Centralizado**: Todas as dependências são gerenciadas em um único lugar
2. **Instalação Rápida**: `npm install` instala dependências de todos os workspaces
3. **Scripts Compartilhados**: Execute comandos em todos os workspaces ou em específicos
4. **Versionamento Unificado**: Todas as partes do sistema estão na mesma versão
5. **Desenvolvimento Simplificado**: Trabalhe com backend e frontend no mesmo repositório

## 🚀 Comandos Principais

### Instalação

```bash
# Instala dependências de todos os workspaces
npm install
```

### Desenvolvimento

```bash
# Executa apenas o backend
npm run dev:backend

# Executa apenas o frontend
npm run dev:frontend

# Para executar ambos simultaneamente, use dois terminais:
# Terminal 1:
npm run dev:backend

# Terminal 2:
npm run dev:frontend
```

### Build

```bash
# Build de todos os workspaces
npm run build

# Build apenas do backend
npm run build:backend

# Build apenas do frontend
npm run build:frontend
```

### Produção

```bash
# Inicia o backend em produção
npm run start:backend

# Preview do frontend em produção
npm run start:frontend
```

### Limpeza

```bash
# Remove node_modules e arquivos de build de todos os workspaces
npm run clean
```

## 📋 Workspaces

### @sistema-web/backend
- **Localização**: `backend/`
- **Tipo**: Backend API (Node.js + Express + TypeScript)
- **Porta**: 3001

### @sistema-web/frontend
- **Localização**: `frontend/`
- **Tipo**: Frontend (React + TypeScript + Vite)
- **Porta**: 3000

## 🔧 Configuração

### .npmrc
Configurações globais do npm para o workspace:
- `save-exact=true`: Salva versões exatas das dependências
- `engine-strict=true`: Valida versões do Node.js e npm
- `prefer-offline=true`: Prefere cache local quando disponível

### .nvmrc
Especifica a versão do Node.js (18.x)

## 📦 Gerenciamento de Dependências

### Adicionar Dependência em um Workspace Específico

```bash
# Backend
npm install <pacote> --workspace=@sistema-web/backend

# Frontend
npm install <pacote> --workspace=@sistema-web/frontend
```

### Adicionar Dependência Dev em um Workspace

```bash
npm install <pacote> --workspace=@sistema-web/backend --save-dev
```

### Adicionar Dependência em Todos os Workspaces

```bash
npm install <pacote> --workspaces
```

### Remover Dependência

```bash
npm uninstall <pacote> --workspace=@sistema-web/backend
```

## 🎯 Workflow de Desenvolvimento

1. **Clone o repositório**
   ```bash
   git clone <repo-url>
   cd sistema-web-completo
   ```

2. **Instale as dependências**
   ```bash
   npm install
   ```

3. **Configure as variáveis de ambiente**
   ```bash
   cd backend
   cp env.example .env
   # Edite o .env com suas configurações
   ```

4. **Configure o Supabase**
   - Execute o script `backend/supabase-setup.sql` no Supabase Dashboard

5. **Execute o projeto**
   ```bash
   # Terminal 1 - Backend
   npm run dev:backend

   # Terminal 2 - Frontend
   npm run dev:frontend
   ```

## 🔍 Verificar Workspaces

```bash
# Lista todos os workspaces
npm ls --workspaces

# Lista dependências de um workspace específico
npm ls --workspace=@sistema-web/backend
```

## 🛠️ Scripts Disponíveis

### Root (package.json)
- `npm run dev` - Executa o backend (padrão)
- `npm run dev:backend` - Executa apenas o backend
- `npm run dev:frontend` - Executa apenas o frontend
- `npm run build` - Build de todos os workspaces
- `npm run build:backend` - Build apenas do backend
- `npm run build:frontend` - Build apenas do frontend
- `npm run start:backend` - Inicia o backend em produção
- `npm run start:frontend` - Preview do frontend em produção
- `npm run clean` - Limpa node_modules e dist de todos os workspaces

## 📝 Notas

- O workspace root é marcado como `private: true` para evitar publicação acidental
- Cada workspace tem seu próprio `package.json` com nome único (`@sistema-web/*`)
- Dependências compartilhadas são instaladas no root quando possível
- Use `npm run <script> --workspace=<nome>` para executar scripts em workspaces específicos

## 🚨 Troubleshooting

### Erro: "Workspace not found"
Certifique-se de que os workspaces estão listados no `package.json` raiz:
```json
{
  "workspaces": [
    "backend",
    "frontend"
  ]
}
```

### Erro: "Cannot find module"
Execute `npm install` na raiz do projeto para instalar todas as dependências.

### Dependências não sincronizadas
Execute `npm install` na raiz para sincronizar todas as dependências dos workspaces.

## 📚 Recursos

- [npm workspaces documentation](https://docs.npmjs.com/cli/v9/using-npm/workspaces)
- [npm workspaces guide](https://docs.npmjs.com/cli/v9/using-npm/workspaces)


