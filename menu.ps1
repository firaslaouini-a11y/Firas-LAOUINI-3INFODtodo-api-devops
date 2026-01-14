# 🎯 MENU PRINCIPAL - PROJET DEVOPS

function Show-Menu {
    Clear-Host
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "   🚀 PROJET DEVOPS - TODO API" -ForegroundColor Cyan
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "📊 État du Projet:" -ForegroundColor Yellow
    
    # Vérifier Git
    if (Test-Path .git) {
        Write-Host "   ✅ Git initialisé" -ForegroundColor Green
    } else {
        Write-Host "   ❌ Git non initialisé" -ForegroundColor Red
    }
    
    # Vérifier venv
    if (Test-Path venv) {
        Write-Host "   ✅ Environnement virtuel créé" -ForegroundColor Green
    } else {
        Write-Host "   ❌ Environnement virtuel manquant" -ForegroundColor Red
    }
    
    # Vérifier Docker
    try {
        docker ps > $null 2>&1
        Write-Host "   ✅ Docker en cours d'exécution" -ForegroundColor Green
    } catch {
        Write-Host "   ⚠️  Docker non démarré" -ForegroundColor Yellow
    }
    
    Write-Host ""
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "   MENU PRINCIPAL" -ForegroundColor White
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  1️⃣  Tester l'application localement (Python)" -ForegroundColor White
    Write-Host "  2️⃣  Builder l'image Docker" -ForegroundColor White
    Write-Host "  3️⃣  Tester Docker (conteneur unique)" -ForegroundColor White
    Write-Host "  4️⃣  Tester Docker Compose (API + Prometheus)" -ForegroundColor White
    Write-Host "  5️⃣  Nettoyer Docker" -ForegroundColor White
    Write-Host ""
    Write-Host "  6️⃣  Instructions pour GitHub" -ForegroundColor White
    Write-Host "  7️⃣  Instructions pour Docker Hub" -ForegroundColor White
    Write-Host "  8️⃣  Instructions pour Kubernetes" -ForegroundColor White
    Write-Host ""
    Write-Host "  9️⃣  Voir la documentation complète" -ForegroundColor White
    Write-Host "  🔟  Préparer la présentation" -ForegroundColor White
    Write-Host ""
    Write-Host "  0️⃣  Quitter" -ForegroundColor Red
    Write-Host ""
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
}

function Test-LocalApp {
    Write-Host ""
    Write-Host "🐍 Test de l'application Python en local..." -ForegroundColor Cyan
    Write-Host ""
    
    if (!(Test-Path venv)) {
        Write-Host "❌ Environnement virtuel non trouvé" -ForegroundColor Red
        Write-Host "⚙️  Création de l'environnement virtuel..." -ForegroundColor Yellow
        python -m venv venv
    }
    
    Write-Host "📦 Activation de l'environnement et installation des dépendances..." -ForegroundColor Yellow
    .\venv\Scripts\Activate.ps1
    pip install -r requirements.txt -q
    
    Write-Host ""
    Write-Host "🧪 Lancement des tests..." -ForegroundColor Yellow
    pytest test_app.py -v --cov=app
    
    Write-Host ""
    Write-Host "✅ Tests terminés!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Pour lancer l'application:" -ForegroundColor Cyan
    Write-Host "  python app.py" -ForegroundColor White
    Write-Host ""
    Pause
}

function Build-Docker {
    Write-Host ""
    Write-Host "🐳 Construction de l'image Docker..." -ForegroundColor Cyan
    .\build-docker.ps1
}

function Test-Docker {
    Write-Host ""
    Write-Host "🧪 Test de Docker..." -ForegroundColor Cyan
    .\run-docker-test.ps1
}

function Test-DockerCompose {
    Write-Host ""
    Write-Host "🐳 Test de Docker Compose..." -ForegroundColor Cyan
    Write-Host ""
    
    try {
        docker ps > $null 2>&1
    } catch {
        Write-Host "❌ Docker n'est pas en cours d'exécution" -ForegroundColor Red
        Write-Host "⚠️  Démarrez Docker Desktop et relancez" -ForegroundColor Yellow
        Pause
        return
    }
    
    Write-Host "🚀 Démarrage de Docker Compose..." -ForegroundColor Yellow
    docker-compose up -d
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ Services démarrés!" -ForegroundColor Green
        Write-Host ""
        Write-Host "⏳ Attente que les services soient prêts..." -ForegroundColor Yellow
        Start-Sleep -Seconds 5
        
        Write-Host ""
        Write-Host "📊 État des conteneurs:" -ForegroundColor Cyan
        docker-compose ps
        
        Write-Host ""
        Write-Host "🌐 Services accessibles:" -ForegroundColor Cyan
        Write-Host "   • API Todo:   http://localhost:5000" -ForegroundColor White
        Write-Host "   • Prometheus: http://localhost:9090" -ForegroundColor White
        Write-Host ""
        Write-Host "📝 Commandes utiles:" -ForegroundColor Cyan
        Write-Host "   • Voir logs:  docker-compose logs -f" -ForegroundColor White
        Write-Host "   • Arrêter:    docker-compose down" -ForegroundColor White
        Write-Host ""
    } else {
        Write-Host "❌ Erreur lors du démarrage" -ForegroundColor Red
    }
    
    Pause
}

function Cleanup-Docker {
    Write-Host ""
    Write-Host "🧹 Nettoyage Docker..." -ForegroundColor Cyan
    .\cleanup-docker.ps1
}

function Show-GitHubInstructions {
    Clear-Host
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "   📦 INSTRUCTIONS GITHUB" -ForegroundColor Cyan
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Consultez le fichier: INSTRUCTIONS_GITHUB.md" -ForegroundColor White
    Write-Host ""
    Write-Host "Étapes résumées:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Créer un repo sur GitHub: devops-todo-api" -ForegroundColor White
    Write-Host "2. Exécuter ces commandes:" -ForegroundColor White
    Write-Host ""
    Write-Host "   git remote add origin https://github.com/VOTRE_USERNAME/devops-todo-api.git" -ForegroundColor Cyan
    Write-Host "   git branch -M main" -ForegroundColor Cyan
    Write-Host "   git push -u origin main" -ForegroundColor Cyan
    Write-Host ""
    Pause
}

function Show-DockerHubInstructions {
    Clear-Host
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "   🐳 INSTRUCTIONS DOCKER HUB" -ForegroundColor Cyan
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Créer un compte sur https://hub.docker.com" -ForegroundColor White
    Write-Host ""
    Write-Host "2. Se connecter à Docker Hub:" -ForegroundColor White
    Write-Host "   docker login" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "3. Tag et push de l'image:" -ForegroundColor White
    Write-Host "   docker tag todo-api:latest VOTRE_USERNAME/todo-api:latest" -ForegroundColor Cyan
    Write-Host "   docker push VOTRE_USERNAME/todo-api:latest" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "4. Configurer les secrets GitHub:" -ForegroundColor White
    Write-Host "   Settings > Secrets > Actions > New repository secret" -ForegroundColor White
    Write-Host "   - DOCKER_USERNAME: votre username Docker Hub" -ForegroundColor Yellow
    Write-Host "   - DOCKER_PASSWORD: votre mot de passe Docker Hub" -ForegroundColor Yellow
    Write-Host ""
    Pause
}

function Show-K8sInstructions {
    Clear-Host
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "   ☸️  INSTRUCTIONS KUBERNETES" -ForegroundColor Cyan
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Installer Minikube:" -ForegroundColor White
    Write-Host "   winget install Kubernetes.minikube" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "2. Démarrer Minikube:" -ForegroundColor White
    Write-Host "   minikube start" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "3. Modifier k8s/deployment.yaml:" -ForegroundColor White
    Write-Host "   Remplacer YOUR_DOCKERHUB_USERNAME par votre username" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "4. Déployer l'application:" -ForegroundColor White
    Write-Host "   kubectl apply -f k8s/namespace.yaml" -ForegroundColor Cyan
    Write-Host "   kubectl apply -f k8s/deployment.yaml -n devops-project" -ForegroundColor Cyan
    Write-Host "   kubectl apply -f k8s/service.yaml -n devops-project" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "5. Vérifier:" -ForegroundColor White
    Write-Host "   kubectl get all -n devops-project" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "6. Accéder à l'application:" -ForegroundColor White
    Write-Host "   minikube service todo-api-service -n devops-project" -ForegroundColor Cyan
    Write-Host ""
    Pause
}

function Show-Documentation {
    Clear-Host
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "   📚 DOCUMENTATION COMPLÈTE" -ForegroundColor Cyan
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Fichiers disponibles:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  📄 START_ICI.md           - Guide de démarrage rapide" -ForegroundColor White
    Write-Host "  📄 README.md              - Guide utilisateur" -ForegroundColor White
    Write-Host "  📄 RESUME_VISUEL.md       - Vue d'ensemble visuelle" -ForegroundColor White
    Write-Host "  📄 PLAN_ACTION.md         - Plan chronologique 10 jours" -ForegroundColor White
    Write-Host "  📄 GUIDE_COMPLET.md       - Guide exhaustif" -ForegroundColor White
    Write-Host "  📄 CONCEPTS_DEVOPS.md     - Concepts DevOps expliqués" -ForegroundColor White
    Write-Host "  📄 COMMANDES.md           - Toutes les commandes" -ForegroundColor White
    Write-Host "  📄 FAQ.md                 - 100+ Questions/Réponses" -ForegroundColor White
    Write-Host "  📄 RAPPORT.md             - Rapport final (présentation)" -ForegroundColor White
    Write-Host "  📄 INSTRUCTIONS_GITHUB.md - Instructions complètes" -ForegroundColor White
    Write-Host ""
    Write-Host "Ouvrez ces fichiers dans VS Code pour les lire!" -ForegroundColor Cyan
    Write-Host ""
    Pause
}

function Prepare-Presentation {
    Clear-Host
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host "   🎤 PRÉPARATION DE LA PRÉSENTATION" -ForegroundColor Cyan
    Write-Host "════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "📋 Checklist de Présentation:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "  [ ] Code sur GitHub" -ForegroundColor White
    Write-Host "  [ ] Tests passent (7/7)" -ForegroundColor White
    Write-Host "  [ ] Image Docker sur Docker Hub" -ForegroundColor White
    Write-Host "  [ ] Pipeline CI/CD fonctionne" -ForegroundColor White
    Write-Host "  [ ] Application fonctionne en local" -ForegroundColor White
    Write-Host "  [ ] Docker Compose fonctionne" -ForegroundColor White
    Write-Host "  [ ] Kubernetes fonctionne" -ForegroundColor White
    Write-Host "  [ ] Démo préparée et testée" -ForegroundColor White
    Write-Host ""
    Write-Host "📄 Support de Présentation:" -ForegroundColor Yellow
    Write-Host "   Consultez RAPPORT.md (1-2 pages)" -ForegroundColor White
    Write-Host ""
    Write-Host "🎬 Script de Démo:" -ForegroundColor Yellow
    Write-Host "   1. Montrer le code (app.py)" -ForegroundColor White
    Write-Host "   2. Lancer les tests (pytest)" -ForegroundColor White
    Write-Host "   3. Montrer Docker Compose" -ForegroundColor White
    Write-Host "   4. Montrer Kubernetes (kubectl get all)" -ForegroundColor White
    Write-Host "   5. Montrer GitHub Actions (pipeline)" -ForegroundColor White
    Write-Host ""
    Write-Host "⏱️  Durée: 10-15 minutes + Q&A" -ForegroundColor Yellow
    Write-Host ""
    Pause
}

# Boucle principale
do {
    Show-Menu
    Write-Host "Choisissez une option (0-10): " -NoNewline -ForegroundColor Yellow
    $choice = Read-Host
    
    switch ($choice) {
        "1" { Test-LocalApp }
        "2" { Build-Docker }
        "3" { Test-Docker }
        "4" { Test-DockerCompose }
        "5" { Cleanup-Docker }
        "6" { Show-GitHubInstructions }
        "7" { Show-DockerHubInstructions }
        "8" { Show-K8sInstructions }
        "9" { Show-Documentation }
        "10" { Prepare-Presentation }
        "0" { 
            Write-Host ""
            Write-Host "👋 Au revoir et bonne chance avec votre projet! 🚀" -ForegroundColor Cyan
            Write-Host ""
            break
        }
        default {
            Write-Host ""
            Write-Host "❌ Option invalide. Choisissez entre 0 et 10." -ForegroundColor Red
            Start-Sleep -Seconds 2
        }
    }
} while ($choice -ne "0")
