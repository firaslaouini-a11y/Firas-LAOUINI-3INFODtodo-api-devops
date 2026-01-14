# 🧪 Script de Test Docker

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   TEST DOCKER - TODO API" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Docker est en cours d'exécution
Write-Host "🔍 Vérification de Docker..." -ForegroundColor Yellow
try {
    docker ps > $null 2>&1
    Write-Host "✅ Docker est en cours d'exécution" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker n'est pas en cours d'exécution" -ForegroundColor Red
    Write-Host "⚠️  Démarrez Docker Desktop et relancez ce script" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "🧹 Nettoyage des conteneurs existants..." -ForegroundColor Yellow
docker stop todo-api-test 2>$null
docker rm todo-api-test 2>$null

Write-Host ""
Write-Host "🚀 Démarrage du conteneur..." -ForegroundColor Yellow
docker run -d -p 5000:5000 --name todo-api-test todo-api:latest

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Conteneur démarré!" -ForegroundColor Green
    Write-Host ""
    Write-Host "⏳ Attente que l'application soit prête..." -ForegroundColor Yellow
    Start-Sleep -Seconds 5
    
    Write-Host ""
    Write-Host "🧪 Test de l'API..." -ForegroundColor Cyan
    Write-Host ""
    
    # Test 1: Health Check
    Write-Host "📍 Test 1: Health Check" -ForegroundColor Yellow
    try {
        $response = Invoke-RestMethod -Uri "http://localhost:5000/health" -Method Get
        Write-Host "✅ Health Check: " -NoNewline -ForegroundColor Green
        Write-Host $response.status -ForegroundColor White
    } catch {
        Write-Host "❌ Health Check échoué" -ForegroundColor Red
    }
    
    Write-Host ""
    
    # Test 2: Create Task
    Write-Host "📍 Test 2: Création de tâche" -ForegroundColor Yellow
    try {
        $body = @{
            title = "Test Docker"
            description = "Test depuis PowerShell"
        } | ConvertTo-Json
        
        $response = Invoke-RestMethod -Uri "http://localhost:5000/api/tasks" -Method Post -Body $body -ContentType "application/json"
        Write-Host "✅ Tâche créée avec ID: " -NoNewline -ForegroundColor Green
        Write-Host $response.id -ForegroundColor White
        $taskId = $response.id
    } catch {
        Write-Host "❌ Création de tâche échouée" -ForegroundColor Red
    }
    
    Write-Host ""
    
    # Test 3: Get All Tasks
    Write-Host "📍 Test 3: Récupération des tâches" -ForegroundColor Yellow
    try {
        $response = Invoke-RestMethod -Uri "http://localhost:5000/api/tasks" -Method Get
        Write-Host "✅ Nombre de tâches: " -NoNewline -ForegroundColor Green
        Write-Host $response.count -ForegroundColor White
    } catch {
        Write-Host "❌ Récupération échouée" -ForegroundColor Red
    }
    
    Write-Host ""
    Write-Host "📊 Logs du conteneur:" -ForegroundColor Cyan
    docker logs todo-api-test --tail 10
    
    Write-Host ""
    Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "   TESTS TERMINÉS" -ForegroundColor Green
    Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "🌐 L'application est accessible sur:" -ForegroundColor Cyan
    Write-Host "   http://localhost:5000" -ForegroundColor White
    Write-Host ""
    Write-Host "📝 Commandes utiles:" -ForegroundColor Cyan
    Write-Host "   - Voir les logs:     docker logs todo-api-test -f" -ForegroundColor White
    Write-Host "   - Stopper:           docker stop todo-api-test" -ForegroundColor White
    Write-Host "   - Supprimer:         docker rm todo-api-test" -ForegroundColor White
    Write-Host "   - Tout nettoyer:     .\cleanup-docker.ps1" -ForegroundColor White
    Write-Host ""
    
} else {
    Write-Host "❌ Erreur lors du démarrage du conteneur" -ForegroundColor Red
}

Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
