# Script para enviar o código para o GitHub
# Repositório: https://github.com/G4bramirez/cursor.git

Write-Host "=== Script de Deploy para GitHub ===" -ForegroundColor Cyan
Write-Host ""

# Função para encontrar o Git
function Find-Git {
    $gitPaths = @(
        "git",
        "C:\Program Files\Git\bin\git.exe",
        "C:\Program Files (x86)\Git\bin\git.exe",
        "$env:LOCALAPPDATA\Programs\Git\bin\git.exe",
        "$env:ProgramFiles\Git\cmd\git.exe",
        "$env:ProgramFiles(x86)\Git\cmd\git.exe"
    )
    
    foreach ($path in $gitPaths) {
        try {
            if ($path -eq "git") {
                $git = Get-Command git -ErrorAction Stop
                return $git.Path
            } elseif (Test-Path $path) {
                return $path
            }
        } catch {
            continue
        }
    }
    
    return $null
}

# Encontrar Git
Write-Host "Procurando Git..." -ForegroundColor Yellow
$gitExe = Find-Git

if (-not $gitExe) {
    Write-Host ""
    Write-Host "ERRO: Git não encontrado no sistema!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Por favor, instale o Git de uma das seguintes formas:" -ForegroundColor Yellow
    Write-Host "1. Baixe em: https://git-scm.com/download/win" -ForegroundColor Cyan
    Write-Host "2. Ou instale via winget: winget install --id Git.Git -e --source winget" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Após instalar o Git, feche e reabra o terminal e execute este script novamente." -ForegroundColor Yellow
    exit 1
}

Write-Host "Git encontrado em: $gitExe" -ForegroundColor Green
Write-Host ""

# Verificar se já é um repositório Git
if (Test-Path ".git") {
    Write-Host "Repositório Git já inicializado." -ForegroundColor Green
} else {
    Write-Host "Inicializando repositório Git..." -ForegroundColor Yellow
    & $gitExe init
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERRO ao inicializar repositório Git!" -ForegroundColor Red
        exit 1
    }
    Write-Host "Repositório inicializado com sucesso!" -ForegroundColor Green
}

# Configurar remote
Write-Host ""
Write-Host "Configurando remote 'origin'..." -ForegroundColor Yellow
& $gitExe remote remove origin 2>$null
& $gitExe remote add origin https://github.com/G4bramirez/cursor.git
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO ao configurar remote!" -ForegroundColor Red
    exit 1
}
Write-Host "Remote configurado com sucesso!" -ForegroundColor Green

# Verificar se há um .gitignore
if (-not (Test-Path ".gitignore")) {
    Write-Host ""
    Write-Host "AVISO: Arquivo .gitignore não encontrado!" -ForegroundColor Yellow
    Write-Host "Criando .gitignore básico..." -ForegroundColor Yellow
    @"
# Dependencies
node_modules/

# Build outputs
backend/dist/
frontend/dist/
frontend/build/

# Environment variables
backend/.env
.env
.env.local

# Database
*.sqlite
*.sqlite3
backend/database.sqlite

# IDE
.vscode/
.idea/
*.swp
*.swo
*~

# OS
.DS_Store
Thumbs.db

# Logs
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*
"@ | Out-File -FilePath ".gitignore" -Encoding UTF8
    Write-Host ".gitignore criado!" -ForegroundColor Green
}

# Adicionar arquivos
Write-Host ""
Write-Host "Adicionando arquivos ao staging..." -ForegroundColor Yellow
& $gitExe add .
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO ao adicionar arquivos!" -ForegroundColor Red
    exit 1
}
Write-Host "Arquivos adicionados com sucesso!" -ForegroundColor Green

# Verificar se há mudanças para commitar
$status = & $gitExe status --porcelain
if ([string]::IsNullOrWhiteSpace($status)) {
    Write-Host ""
    Write-Host "Nenhuma mudança para commitar. Verificando se há commits..." -ForegroundColor Yellow
    $commitCount = & $gitExe rev-list --count HEAD 2>$null
    if ($commitCount -eq "0" -or [string]::IsNullOrWhiteSpace($commitCount)) {
        Write-Host "Nenhum commit encontrado. Criando commit inicial..." -ForegroundColor Yellow
        & $gitExe commit -m "Initial commit"
        if ($LASTEXITCODE -ne 0) {
            Write-Host "ERRO ao criar commit!" -ForegroundColor Red
            exit 1
        }
        Write-Host "Commit inicial criado com sucesso!" -ForegroundColor Green
    } else {
        Write-Host "Já existem commits no repositório." -ForegroundColor Green
    }
} else {
    Write-Host ""
    Write-Host "Criando commit..." -ForegroundColor Yellow
    & $gitExe commit -m "Update project files"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERRO ao criar commit!" -ForegroundColor Red
        exit 1
    }
    Write-Host "Commit criado com sucesso!" -ForegroundColor Green
}

# Verificar branch atual
$currentBranch = & $gitExe branch --show-current
if ([string]::IsNullOrWhiteSpace($currentBranch)) {
    Write-Host ""
    Write-Host "Criando branch 'main'..." -ForegroundColor Yellow
    & $gitExe branch -M main
    $currentBranch = "main"
}

# Fazer push
Write-Host ""
Write-Host "Enviando para o GitHub..." -ForegroundColor Yellow
Write-Host "Repositório: https://github.com/G4bramirez/cursor.git" -ForegroundColor Cyan
Write-Host "Branch: $currentBranch" -ForegroundColor Cyan
Write-Host ""
Write-Host "NOTA: Você pode precisar autenticar com suas credenciais do GitHub." -ForegroundColor Yellow
Write-Host ""

& $gitExe push -u origin $currentBranch
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "ERRO ao fazer push!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Possíveis causas:" -ForegroundColor Yellow
    Write-Host "1. Você precisa autenticar no GitHub" -ForegroundColor Yellow
    Write-Host "2. O repositório pode não existir ou você não tem permissão" -ForegroundColor Yellow
    Write-Host "3. Verifique suas credenciais do GitHub" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Você pode tentar novamente executando:" -ForegroundColor Cyan
    Write-Host "  git push -u origin $currentBranch" -ForegroundColor White
    exit 1
}

Write-Host ""
Write-Host "=== Deploy concluído com sucesso! ===" -ForegroundColor Green
Write-Host ""
Write-Host "Seu código foi enviado para: https://github.com/G4bramirez/cursor.git" -ForegroundColor Cyan

