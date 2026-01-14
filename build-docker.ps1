# 🐳 Script de Build Docker

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   BUILD DOCKER - TODO API" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Docker est en cours d'exécution
Write-Host "🔍 Vérification de Docker..." -ForegroundColor Yellow
$dockerRunning = $false
try {
    docker ps > $null 2>&1
    $dockerRunning = $true
    Write-Host "✅ Docker est en cours d'exécution" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker n'est pas en cours d'exécution" -ForegroundColor Red
    Write-Host ""
    Write-Host "⚠️  ATTENTION: Vous devez démarrer Docker Desktop!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "📝 Instructions:" -ForegroundColor Cyan
    Write-Host "   1. Recherchez 'Docker Desktop' dans le menu Démarrer" -ForegroundColor White
    Write-Host "   2. Lancez Docker Desktop" -ForegroundColor White
    Write-Host "   3. Attendez que Docker soit prêt (icône Docker dans la barre des tâches)" -ForegroundColor White
    Write-Host "   4. Relancez ce script" -ForegroundColor White
    Write-Host ""
    Write-Host "Appuyez sur une touche pour quitter..." -ForegroundColor Gray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

Write-Host ""
Write-Host "🔨 Construction de l'image Docker..." -ForegroundColor Yellow
docker build -t todo-api:latest .

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Image Docker construite avec succès!" -ForegroundColor Green
    Write-Host ""
    
    # Afficher les images
    Write-Host "📦 Images Docker disponibles:" -ForegroundColor Cyan
    docker images | Select-String "todo-api"
    
    Write-Host ""
    Write-Host "🚀 Prochaines étapes:" -ForegroundColor Cyan
    Write-Host "   1. Tester l'image: .\run-docker-test.ps1" -ForegroundColor White
    Write-Host "   2. Lancer avec Compose: docker-compose up -d" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "❌ Erreur lors de la construction de l'image" -ForegroundColor Red
    Write-Host ""
}

Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
