# 🧹 Script de Nettoyage Docker

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   NETTOYAGE DOCKER" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "🧹 Arrêt et suppression des conteneurs de test..." -ForegroundColor Yellow
docker stop todo-api-test 2>$null
docker rm todo-api-test 2>$null

Write-Host ""
Write-Host "🧹 Arrêt de Docker Compose..." -ForegroundColor Yellow
docker-compose down 2>$null

Write-Host ""
Write-Host "✅ Nettoyage terminé!" -ForegroundColor Green
Write-Host ""

Write-Host "📊 État actuel des conteneurs:" -ForegroundColor Cyan
docker ps -a | Select-String "todo-api"

Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
