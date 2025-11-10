# Script para criar o arquivo .env a partir do env.example
# Execute este script no PowerShell na raiz do projeto

$envExamplePath = Join-Path $PSScriptRoot "backend\env.example"
$envPath = Join-Path $PSScriptRoot "backend\.env"

if (Test-Path $envExamplePath) {
    Copy-Item $envExamplePath $envPath -Force
    Write-Host "✅ Arquivo .env criado com sucesso em: $envPath" -ForegroundColor Green
} else {
    Write-Host "❌ Arquivo env.example não encontrado em: $envExamplePath" -ForegroundColor Red
    exit 1
}



