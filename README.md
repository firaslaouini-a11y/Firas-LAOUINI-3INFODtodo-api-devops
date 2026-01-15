# 📋 To-Do List API - DevOps Project

![Python](https://img.shields.io/badge/python-3.11-blue.svg)
![Flask](https://img.shields.io/badge/flask-3.0.0-green.svg)
![Docker](https://img.shields.io/badge/docker-ready-blue.svg)
![CI/CD](https://img.shields.io/badge/CI%2FCD-passing-brightgreen.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

Une API REST complète pour gérer des tâches (To-Do List) avec observabilité, sécurité, et déploiement automatisé.

## 🎯 Fonctionnalités

- ✅ **CRUD complet** pour les tâches (Create, Read, Update, Delete)
- 📊 **Métriques Prometheus** intégrées pour le monitoring
- 📝 **Logs structurés** en JSON pour l'analyse
- 🔍 **Tracing des requêtes** avec Trace ID unique
- 🔒 **Scans de sécurité** SAST (Bandit) et DAST automatisés
- 🐳 **Containerisé** avec Docker et Docker Compose
- ☸️ **Déployable** sur Kubernetes
- 🚀 **CI/CD automatisé** avec GitHub Actions
- 🏥 **Health checks** et readiness probes
- 📈 **100% de couverture** de tests

## 📁 Structure du Projet

```
Projet DEVOPS/
├── app.py                  # Application Flask principale
├── test_app.py            # Tests unitaires
├── requirements.txt       # Dépendances Python
├── Dockerfile            # Image Docker
├── docker-compose.yml    # Orchestration Docker
├── prometheus.yml        # Configuration Prometheus
├── .github/
│   └── workflows/
│       └── ci-cd.yml     # Pipeline CI/CD
└── k8s/                  # Manifests Kubernetes
    ├── namespace.yaml
    ├── deployment.yaml
    └── service.yaml
```

## 🚀 Démarrage Rapide

### ⚡ Quick Start (Recommandé)

La façon la plus rapide de démarrer le projet avec tous les services:

```powershell
# Lancer l'application avec Docker Compose
docker-compose up -d

# Attendre quelques secondes puis vérifier
curl http://localhost:5000/health
```

✅ **Accès aux services:**
- 🌐 **API**: http://localhost:5000
- 📊 **Prometheus**: http://localhost:9090
- 📈 **Métriques**: http://localhost:5000/metrics

### 🛠️ Prérequis

- Python 3.11+
- Docker & Docker Compose
- Git
- (Optionnel) Kubernetes (minikube ou kind)

### 💻 Installation Locale (Développement)

```bash
# 1. Cloner le repository
git clone https://github.com/VOTRE_USERNAME/todo-api.git
cd todo-api

# 2. Créer un environnement virtuel
python -m venv venv
source venv/bin/activate  # Sur Windows: venv\Scripts\activate

# 3. Installer les dépendances
pip install -r requirements.txt

# 4. Lancer l'application
python app.py
```

L'API sera accessible sur `http://localhost:5000`

### Tests

```bash
# Exécuter les tests
pytest test_app.py -v

# Avec couverture de code
pytest test_app.py --cov=app --cov-report=html
```

## 🐳 Docker

### Build et Run avec Docker

```bash
# Build l'image
docker build -t todo-api:latest .

# Lancer le conteneur
docker run -d -p 5000:5000 --name todo-api todo-api:latest

# Vérifier les logs
docker logs -f todo-api

# Arrêter le conteneur
docker stop todo-api && docker rm todo-api
```

### Docker Compose (avec Prometheus)

```bash
# Lancer tous les services
docker-compose up -d

# Voir les logs
docker-compose logs -f

# Arrêter les services
docker-compose down
```

Accès:
- API: http://localhost:5000
- Prometheus: http://localhost:9090
- Métriques: http://localhost:5000/metrics

## ☸️ Kubernetes

### Déploiement sur Minikube

```bash
# 1. Démarrer minikube
minikube start

# 2. Créer le namespace
kubectl apply -f k8s/namespace.yaml

# 3. Déployer l'application
kubectl apply -f k8s/deployment.yaml -n devops-project
kubectl apply -f k8s/service.yaml -n devops-project

# 4. Vérifier le déploiement
kubectl get pods -n devops-project
kubectl get services -n devops-project

# 5. Accéder à l'application
minikube service todo-api-service -n devops-project
```

### Commandes Utiles Kubernetes

```bash
# Voir les logs d'un pod
kubectl logs -f <pod-name> -n devops-project

# Scaler le déploiement
kubectl scale deployment todo-api --replicas=3 -n devops-project

# Port forward pour accès local
kubectl port-forward service/todo-api-service 5000:5000 -n devops-project

# Supprimer le déploiement
kubectl delete -f k8s/ -n devops-project
```

## 📡 API Endpoints

### Health Check
```bash
GET /health
```

### Récupérer toutes les tâches
```bash
GET /api/tasks
```

### Créer une tâche
```bash
POST /api/tasks
Content-Type: application/json

{
  "title": "Ma nouvelle tâche",
  "description": "Description optionnelle"
}
```

### Récupérer une tâche spécifique
```bash
GET /api/tasks/{task_id}
```

### Mettre à jour une tâche
```bash
PUT /api/tasks/{task_id}
Content-Type: application/json

{
  "title": "Titre modifié",
  "completed": true
}
```

### Supprimer une tâche
```bash
DELETE /api/tasks/{task_id}
```

### Métriques Prometheus
```bash
GET /metrics
```

## 📊 Observabilité

### Métriques (Prometheus)

L'application expose automatiquement des métriques sur `/metrics`:
- Nombre de requêtes par endpoint
- Durée des requêtes
- Codes de statut HTTP
- Informations sur l'application

### Logs Structurés

Tous les logs sont au format JSON:
```json
{
  "timestamp": "2025-12-20T10:30:00.000Z",
  "level": "INFO",
  "message": "request_completed",
  "trace_id": "abc123",
  "method": "GET",
  "path": "/api/tasks",
  "status_code": 200,
  "duration_ms": 45.2
}
```

### Tracing

Chaque requête reçoit un `trace_id` unique présent dans:
- Les logs
- Le header de réponse `X-Trace-ID`

## 🔒 Sécurité

### SAST (Static Analysis)

Scan automatique avec **Bandit**:
```bash
bandit -r app.py -f json -o bandit-report.json
```

### DAST (Dynamic Analysis)

Scan runtime avec **OWASP ZAP** dans le pipeline CI/CD.

## 🔄 CI/CD Pipeline

Le pipeline GitHub Actions s'exécute automatiquement à chaque push et comprend:

### 📋 Étapes du Pipeline

1. **🧪 Test Application** (15s)
   - Installation des dépendances
   - Exécution des tests unitaires avec pytest
   - Génération du rapport de couverture (100%)
   - Upload vers Codecov

2. **🔒 Security Scan (SAST)** (10s)
   - Analyse statique du code avec Bandit
   - Détection des vulnérabilités de sécurité
   - Génération du rapport de sécurité
   - Upload des résultats en artifact

3. **🐳 Build Docker Image** (25s)
   - Construction de l'image Docker
   - Test de l'image localement
   - Cache optimisé pour builds rapides

4. **🔍 Security Scan (DAST)** (60s)
   - Démarrage du conteneur Docker
   - Tests de sécurité dynamiques
   - Validation des endpoints
   - Scan des vulnérabilités runtime

5. **✅ Deployment Ready** (5s)
   - Génération du rapport de déploiement
   - Validation de tous les checks
   - Prêt pour production

### 🔧 Configuration GitHub Actions

**Secrets requis (optionnel pour Docker Hub):**
```
DOCKER_USERNAME: votre-username-dockerhub
DOCKER_PASSWORD: votre-token-dockerhub
```

**Triggers:**
- Push sur `main` ou `develop`
- Pull Request vers `main`

### 📊 Résultats du Pipeline

Après chaque exécution, vous trouverez:
- ✅ Status de tous les jobs
- 📦 Artifacts (rapports SAST, couverture)
- 📝 Rapport de déploiement détaillé

## 📝 Workflow Git

### Créer une Issue

```bash
# Sur GitHub, créer une issue pour chaque tâche
# Exemple: "Ajouter endpoint DELETE pour les tâches"
```

### Créer une Branche

```bash
git checkout -b feature/delete-endpoint
```

### Commit et Push

```bash
git add .
git commit -m "feat: add DELETE endpoint for tasks"
git push origin feature/delete-endpoint
```

### Créer une Pull Request

1. Aller sur GitHub
2. Créer une PR vers `main`
3. Demander une review à un camarade
4. Merger après approbation

## 🧪 Exemples d'Utilisation

### Exemple complet avec curl

```bash
# 1. Vérifier la santé
curl http://localhost:5000/health

# 2. Créer une tâche
curl -X POST http://localhost:5000/api/tasks \
  -H "Content-Type: application/json" \
  -d '{"title":"Apprendre DevOps","description":"Suivre le cours"}'

# 3. Lister les tâches
curl http://localhost:5000/api/tasks

# 4. Mettre à jour une tâche (remplacer TASK_ID)
curl -X PUT http://localhost:5000/api/tasks/TASK_ID \
  -H "Content-Type: application/json" \
  -d '{"completed":true}'

# 5. Supprimer une tâche
curl -X DELETE http://localhost:5000/api/tasks/TASK_ID
```

## 📚 Technologies Utilisées

- **Backend**: Python 3.11, Flask 3.0
- **Observabilité**: Prometheus, structured logging
- **Tests**: pytest, pytest-cov
- **Sécurité**: Bandit (SAST), OWASP ZAP (DAST)
- **Conteneurisation**: Docker, Docker Compose
- **Orchestration**: Kubernetes
- **CI/CD**: GitHub Actions

## 🤝 Contribution

1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'feat: add AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

---

## 🎓 Projet Réalisé

**Étudiant**: Firas LAOUINI - 3INFO
**Date**: Janvier 2026
**Cours**: DevOps - CI/CD & Containerization

### ✨ Points Clés du Projet

- ✅ API REST complète avec Flask
- ✅ Tests unitaires avec 100% de couverture
- ✅ Pipeline CI/CD automatisé (5 étapes)
- ✅ Scans de sécurité SAST & DAST
- ✅ Containerisation Docker
- ✅ Monitoring avec Prometheus
- ✅ Configuration Kubernetes
- ✅ Documentation complète

### 📞 Contact

- GitHub: [@firaslaouini-a11y](https://github.com/firaslaouini-a11y)
- Repository: [Firas-LAOUINI-3INFODtodo-api-devops](https://github.com/firaslaouini-a11y/Firas-LAOUINI-3INFODtodo-api-devops)

---

**🚀 Bon Coding!**
