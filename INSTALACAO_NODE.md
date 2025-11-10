# 📦 Instalação do Node.js e npm

## ❌ Problema Detectado

O Node.js e npm não foram encontrados no seu sistema. É necessário instalá-los para executar este projeto.

## 🚀 Como Instalar

### Opção 1: Instalação Direta (Recomendado)

1. **Baixe o Node.js:**
   - Acesse: https://nodejs.org/
   - Baixe a versão LTS (Long Term Support)
   - Versão recomendada: Node.js 18.x ou superior

2. **Execute o instalador:**
   - Execute o arquivo `.msi` baixado
   - Siga o assistente de instalação
   - **Importante**: Marque a opção "Add to PATH" durante a instalação

3. **Verifique a instalação:**
   ```bash
   node --version
   npm --version
   ```

### Opção 2: Usando Chocolatey (Windows)

Se você tem o Chocolatey instalado:

```bash
choco install nodejs-lts
```

### Opção 3: Usando Winget (Windows 10/11)

```bash
winget install OpenJS.NodeJS.LTS
```

### Opção 4: Usando NVM (Node Version Manager)

1. **Instale o NVM para Windows:**
   - Acesse: https://github.com/coreybutler/nvm-windows/releases
   - Baixe e instale o `nvm-setup.exe`

2. **Instale o Node.js via NVM:**
   ```bash
   nvm install 18
   nvm use 18
   ```

## ✅ Verificação da Instalação

Após a instalação, abra um **novo terminal** (PowerShell, CMD ou Git Bash) e execute:

```bash
node --version
npm --version
```

Você deve ver as versões instaladas, por exemplo:
```
v18.17.0
9.6.7
```

## 🔄 Reiniciar o Terminal

**IMPORTANTE**: Após instalar o Node.js, você precisa:
1. Fechar todos os terminais abertos
2. Abrir um novo terminal
3. Navegar até a pasta do projeto
4. Executar `npm install`

## 📝 Próximos Passos

Após instalar o Node.js:

1. **Navegue até a pasta do projeto:**
   ```bash
   cd "C:\Users\Pichau\OneDrive\Área de Trabalho\Cursor glen"
   ```

2. **Instale as dependências:**
   ```bash
   npm install
   ```

3. **Configure o backend:**
   ```bash
   cd backend
   copy env.example .env
   ```

4. **Execute o projeto:**
   ```bash
   # Terminal 1
   npm run dev:backend

   # Terminal 2
   npm run dev:frontend
   ```

## 🆘 Problemas Comuns

### "node não é reconhecido"
- Reinicie o terminal após a instalação
- Verifique se o Node.js está no PATH:
  ```bash
  $env:PATH -split ';' | Select-String node
  ```

### "npm não é reconhecido"
- O npm vem junto com o Node.js
- Se o Node.js está instalado mas o npm não funciona, reinstale o Node.js

### Versão incorreta
- Este projeto requer Node.js 18+
- Verifique a versão: `node --version`
- Se necessário, instale uma versão mais recente

## 📚 Recursos

- [Node.js Official Website](https://nodejs.org/)
- [npm Documentation](https://docs.npmjs.com/)
- [NVM for Windows](https://github.com/coreybutler/nvm-windows)

---

**Após instalar o Node.js, volte e execute `npm install` novamente!** 🚀




