@echo off
REM Script para criar o arquivo .env a partir do env.example
REM Execute este script na pasta backend

if exist "env.example" (
    copy "env.example" ".env" >nul
    echo ✅ Arquivo .env criado com sucesso!
    echo 📝 Arquivo localizado em: %CD%\.env
) else (
    echo ❌ Arquivo env.example não encontrado!
    echo 📂 Certifique-se de executar este script na pasta backend
    pause
)

