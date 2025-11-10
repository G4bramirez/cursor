# Script para fazer deploy no GitHub
# Este script deve ser executado no diretório do projeto

$ErrorActionPreference = "Stop"

# Caminho do Git
$gitExe = "C:\Program Files\Git\bin\git.exe"

# Verificar se o Git existe
if (-not (Test-Path $gitExe)) {
    Write-Host "Git não encontrado em: $gitExe" -ForegroundColor Red
    exit 1
}

Write-Host "=== Configurando repositório Git ===" -ForegroundColor Cyan
Write-Host ""

# Remover .git se existir no diretório atual
if (Test-Path ".git") {
    Write-Host "Removendo repositório Git existente..." -ForegroundColor Yellow
    Remove-Item -Path ".git" -Recurse -Force
}

# Remover .git do diretório do usuário se existir
$userGitPath = "$env:USERPROFILE\.git"
if (Test-Path $userGitPath) {
    Write-Host "Removendo repositório Git do diretório do usuário..." -ForegroundColor Yellow
    Remove-Item -Path $userGitPath -Recurse -Force
}

# Inicializar repositório
Write-Host "Inicializando repositório Git..." -ForegroundColor Yellow
& $gitExe init
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO ao inicializar repositório!" -ForegroundColor Red
    exit 1
}

# Configurar remote
Write-Host "Configurando remote 'origin'..." -ForegroundColor Yellow
& $gitExe remote add origin https://github.com/G4bramirez/cursor.git
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO ao configurar remote!" -ForegroundColor Red
    exit 1
}

# Adicionar arquivos
Write-Host "Adicionando arquivos..." -ForegroundColor Yellow
& $gitExe add .
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO ao adicionar arquivos!" -ForegroundColor Red
    exit 1
}

# Fazer commit
Write-Host "Criando commit..." -ForegroundColor Yellow
& $gitExe commit -m "Initial commit"
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO ao criar commit!" -ForegroundColor Red
    exit 1
}

# Renomear branch para main
Write-Host "Renomeando branch para 'main'..." -ForegroundColor Yellow
& $gitExe branch -M main

# Fazer push
Write-Host ""
Write-Host "Enviando para o GitHub..." -ForegroundColor Yellow
Write-Host "NOTA: Você pode precisar autenticar com suas credenciais do GitHub." -ForegroundColor Cyan
Write-Host ""

& $gitExe push -u origin main
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "ERRO ao fazer push!" -ForegroundColor Red
    Write-Host "Possíveis causas:" -ForegroundColor Yellow
    Write-Host "1. Você precisa autenticar no GitHub" -ForegroundColor Yellow
    Write-Host "2. O repositório pode não existir ou você não tem permissão" -ForegroundColor Yellow
    Write-Host "3. Verifique suas credenciais do GitHub" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "=== Deploy concluído com sucesso! ===" -ForegroundColor Green
Write-Host "Repositório: https://github.com/G4bramirez/cursor.git" -ForegroundColor Cyan

