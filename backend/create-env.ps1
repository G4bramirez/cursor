# Script para criar o arquivo .env a partir do env.example
# Execute este script na pasta backend

if (Test-Path "env.example") {
    Copy-Item -Path "env.example" -Destination ".env" -Force
    Write-Host "✅ Arquivo .env criado com sucesso!" -ForegroundColor Green
    Write-Host "📝 Arquivo localizado em: $PWD\.env" -ForegroundColor Cyan
} else {
    Write-Host "❌ Arquivo env.example não encontrado!" -ForegroundColor Red
    Write-Host "📂 Certifique-se de executar este script na pasta backend" -ForegroundColor Yellow
}


