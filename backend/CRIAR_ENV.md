# 📝 Como Criar o Arquivo .env

O arquivo `.env` é necessário para configurar as variáveis de ambiente do backend.

## 🚀 Método 1: PowerShell (Recomendado)

1. Abra o PowerShell na pasta `backend`
2. Execute o script:
   ```powershell
   .\create-env.ps1
   ```

Ou execute diretamente:
```powershell
Copy-Item -Path "env.example" -Destination ".env"
```

## 🚀 Método 2: CMD (Prompt de Comando)

1. Abra o CMD na pasta `backend`
2. Execute:
   ```cmd
   copy env.example .env
   ```

## 🚀 Método 3: Manual

1. Navegue até a pasta `backend`
2. Copie o arquivo `env.example`
3. Renomeie a cópia para `.env`

## ✅ Verificação

Após criar o arquivo, verifique se ele foi criado:

```powershell
Test-Path .env
```

Deve retornar `True`.

## 📋 Conteúdo do Arquivo

O arquivo `.env` deve conter:

```
PORT=3001
JWT_SECRET=CeaQNo3fsMev/FB5lbM+n1Mak10YMuWERYDsOrEXto2kqJg+HbGC5VDNcPwY6B/x4tSxS+RurKp/iEm9MeYoXQ==
NODE_ENV=development

# Supabase Configuration
SUPABASE_URL=https://vcejovevmafctbypfvnf.supabase.co
SUPABASE_SERVICE_ROLE_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZjZWpvdmV2bWFmY3RieXBmdm5mIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc2MjcxNzcxOCwiZXhwIjoyMDc4MjkzNzE4fQ.lE20l6-BxEU9L5nP2AIiPVq_6FrbZnx7wsKWVfGfWeY
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZjZWpvdmV2bWFmY3RieXBmdm5mIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI3MTc3MTgsImV4cCI6MjA3ODI5MzcxOH0.a1vQR7-cebcGQiCSLql7ZrQKYXtVUw4Wz5k4A97UTsM
```

## 🔒 Segurança

⚠️ **IMPORTANTE**: O arquivo `.env` está no `.gitignore` e não será commitado no Git. Isso é uma boa prática de segurança.

---

**Após criar o arquivo `.env`, você pode executar o backend!** 🚀

