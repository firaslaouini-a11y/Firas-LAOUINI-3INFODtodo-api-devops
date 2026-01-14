# ⚡ COMMANDES RAPIDES - Windows PowerShell

## 📋 Étape 1: Setup Initial

```powershell
# Naviguer vers le projet
cd "c:\Users\aouin\OneDrive\Bureau\.vscode\Projet DEVOPS"

# Initialiser Git
git init
git config user.name "Votre Nom"
git config user.email "votre.email@example.com"
git add .
git commit -m "feat: initial project setup"

# Créer un environnement virtuel Python
python -m venv venv
.\venv\Scripts\activate

# Installer les dépendances
pip install -r requirements.txt
```

## 🧪 Étape 2: Tester Localement

```powershell
# Terminal 1: Lancer l'application
python app.py

# Terminal 2: Tester les endpoints
# Health check
curl http://localhost:5000/health

# Créer une tâche
curl -X POST http://localhost:5000/api/tasks -H "Content-Type: application/json" -d '{\"title\":\"Test Task\",\"description\":\"Ma première tâche\"}'

# Lister les tâches
curl http://localhost:5000/api/tasks

# Voir les métriques
curl http://localhost:5000/metrics

# Lancer les tests
pytest test_app.py -v

# Tests avec couverture
pytest test_app.py --cov=app --cov-report=html
```

## 🐳 Étape 3: Docker

```powershell
# Builder l'image Docker
docker build -t todo-api:v1 .

# Lister les images
docker images

# Lancer un conteneur
docker run -d -p 5000:5000 --name todo-api todo-api:v1

# Vérifier que ça tourne
docker ps

# Voir les logs
docker logs -f todo-api

# Tester l'API dans Docker
curl http://localhost:5000/health
curl http://localhost:5000/api/tasks

# Arrêter et supprimer
docker stop todo-api
docker rm todo-api

# Lancer avec Docker Compose (API + Prometheus)
docker-compose up -d

# Voir les logs
docker-compose logs -f

# Accéder aux services
# API: http://localhost:5000
# Prometheus: http://localhost:9090

# Arrêter Docker Compose
docker-compose down
```

## 🔐 Étape 4: Sécurité (SAST/DAST)

```powershell
# SAST avec Bandit
pip install bandit
bandit -r app.py -f json -o bandit-report.json
bandit -r app.py

# DAST avec OWASP ZAP (nécessite Docker)
docker run -t ghcr.io/zaproxy/zaproxy:stable zap-baseline.py -t http://host.docker.internal:5000
```

## 🚀 Étape 5: Pusher sur Docker Hub

```powershell
# Se connecter à Docker Hub
docker login
# Username: votre_username
# Password: votre_token

# Tagger l'image
docker tag todo-api:v1 VOTRE_USERNAME/todo-api:latest
docker tag todo-api:v1 VOTRE_USERNAME/todo-api:v1

# Pusher sur Docker Hub
docker push VOTRE_USERNAME/todo-api:latest
docker push VOTRE_USERNAME/todo-api:v1

# Vérifier sur https://hub.docker.com
```

## ☸️ Étape 6: Kubernetes (Minikube)

```powershell
# Démarrer Minikube
minikube start

# Vérifier que ça marche
kubectl get nodes

# IMPORTANT: Modifier k8s/deployment.yaml
# Remplacer YOUR_DOCKERHUB_USERNAME par votre username réel

# Créer le namespace
kubectl apply -f k8s/namespace.yaml

# Déployer l'application
kubectl apply -f k8s/deployment.yaml -n devops-project
kubectl apply -f k8s/service.yaml -n devops-project

# Vérifier le déploiement
kubectl get all -n devops-project

# Attendre que les pods soient Ready
kubectl get pods -n devops-project -w
# (Ctrl+C pour arrêter)

# Voir les logs d'un pod
kubectl get pods -n devops-project  # Noter le nom
kubectl logs -f POD_NAME -n devops-project

# Accéder à l'application
minikube service todo-api-service -n devops-project

# OU port-forward
kubectl port-forward service/todo-api-service 5000:5000 -n devops-project
# Puis aller sur http://localhost:5000

# Scaler à 3 réplicas
kubectl scale deployment todo-api --replicas=3 -n devops-project

# Vérifier
kubectl get pods -n devops-project
```

## 🔄 Étape 7: GitHub

```powershell
# Créer un repository sur GitHub (via le site web)
# Puis connecter le repo local

git remote add origin https://github.com/VOTRE_USERNAME/devops-todo-api.git
git branch -M main
git push -u origin main

# Créer une branche pour une nouvelle feature
git checkout -b feature/nouvelle-fonctionnalite

# Faire des modifications...
# (éditer des fichiers)

# Commiter
git add .
git commit -m "feat: ajouter nouvelle fonctionnalité"

# Pusher la branche
git push origin feature/nouvelle-fonctionnalite

# Créer une Pull Request sur GitHub
# Merger après review
```

## 🛠️ Commandes Utiles

```powershell
# Python - Lister les packages installés
pip list

# Python - Générer requirements.txt
pip freeze > requirements.txt

# Docker - Nettoyer tout
docker system prune -a

# Docker - Voir l'utilisation disque
docker system df

# Kubernetes - Describe un pod (debug)
kubectl describe pod POD_NAME -n devops-project

# Kubernetes - Voir les events
kubectl get events -n devops-project --sort-by='.lastTimestamp'

# Kubernetes - Supprimer tout le namespace
kubectl delete namespace devops-project

# Kubernetes - Redémarrer un deployment
kubectl rollout restart deployment/todo-api -n devops-project

# Git - Voir l'historique
git log --oneline --graph --all

# Git - Annuler le dernier commit (garder les changements)
git reset --soft HEAD~1

# Git - Voir les différences
git diff
```

## 📊 Vérifications Finales

```powershell
# 1. Application locale fonctionne ?
python app.py
# Ouvrir http://localhost:5000/health

# 2. Tests passent ?
pytest test_app.py -v

# 3. Docker fonctionne ?
docker run --rm -p 5000:5000 todo-api:v1
# Ouvrir http://localhost:5000/health

# 4. Image sur Docker Hub ?
# Vérifier sur https://hub.docker.com

# 5. Kubernetes fonctionne ?
kubectl get pods -n devops-project
kubectl get services -n devops-project

# 6. CI/CD GitHub Actions ?
# Vérifier sur GitHub → Actions tab

# 7. Métriques accessibles ?
curl http://localhost:5000/metrics

# 8. Logs structurés ?
docker logs todo-api | head -n 10
```

## 🆘 Dépannage Rapide

```powershell
# Problème: Port déjà utilisé
Get-NetTCPConnection -LocalPort 5000
Stop-Process -Id (Get-NetTCPConnection -LocalPort 5000).OwningProcess -Force

# Problème: Environnement virtuel non activé
.\venv\Scripts\activate

# Problème: Kubernetes pod en CrashLoopBackOff
kubectl logs POD_NAME -n devops-project
kubectl describe pod POD_NAME -n devops-project

# Problème: Image Docker ne se pull pas
docker pull VOTRE_USERNAME/todo-api:latest
# Vérifier que l'image est publique sur Docker Hub

# Problème: Minikube ne démarre pas
minikube delete
minikube start --driver=docker
```

## 📝 Checklist Avant Présentation

- [ ] Code pushé sur GitHub
- [ ] Tests passent (vert ✅)
- [ ] CI/CD fonctionne
- [ ] Image Docker sur Docker Hub
- [ ] Application déployée sur Kubernetes
- [ ] README.md complet
- [ ] Rapport final écrit
- [ ] Présentation préparée

## 🎯 Commandes de Demo Live

```powershell
# 1. Montrer l'API en local
curl http://localhost:5000/health
curl -X POST http://localhost:5000/api/tasks -H "Content-Type: application/json" -d '{\"title\":\"Demo Task\"}'
curl http://localhost:5000/api/tasks

# 2. Montrer les métriques
curl http://localhost:5000/metrics

# 3. Montrer Kubernetes
kubectl get all -n devops-project
kubectl get pods -n devops-project
kubectl logs POD_NAME -n devops-project | tail -n 20

# 4. Scaler en live
kubectl scale deployment todo-api --replicas=5 -n devops-project
kubectl get pods -n devops-project -w

# 5. Montrer la CI/CD sur GitHub
# (naviguer vers GitHub → Actions dans le navigateur)
```

---

**Astuce**: Gardez ce fichier ouvert pendant que vous travaillez ! 🚀
