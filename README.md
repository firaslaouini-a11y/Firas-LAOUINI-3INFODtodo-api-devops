# 📋 To-Do List API - DevOps Project

![Python](https://img.shields.io/badge/python-3.11-blue.svg)
![Flask](https://img.shields.io/badge/flask-3.0.0-green.svg)
![Docker](https://img.shields.io/badge/docker-ready-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

Une API REST simple pour gérer des tâches (To-Do List) avec observabilité complète, sécurité, et déploiement Kubernetes.

## 🎯 Fonctionnalités

- ✅ CRUD complet pour les tâches (Create, Read, Update, Delete)
- 📊 Métriques Prometheus intégrées
- 📝 Logs structurés en JSON
- 🔍 Tracing des requêtes avec Trace ID
- 🔒 Scans de sécurité SAST (Bandit) et DAST (OWASP ZAP)
- 🐳 Containerisé avec Docker
- ☸️ Déployable sur Kubernetes
- 🚀 CI/CD avec GitHub Actions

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

### Prérequis

- Python 3.11+
- Docker & Docker Compose
- Kubernetes (minikube ou kind)
- Git

### Installation Locale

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

Le pipeline GitHub Actions comprend:

1. **Test**: Tests unitaires avec couverture
2. **SAST**: Scan statique avec Bandit
3. **Build**: Construction et push de l'image Docker
4. **DAST**: Scan dynamique avec OWASP ZAP
5. **Deploy**: Prêt pour déploiement Kubernetes

### Configuration Requise

Ajouter ces secrets dans GitHub:
- `DOCKER_USERNAME`: Votre username Docker Hub
- `DOCKER_PASSWORD`: Votre token Docker Hub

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

## 📄 Licence

Distribué sous licence MIT. Voir `LICENSE` pour plus d'informations.

## 👤 Auteur

Votre Nom - Projet DevOps 2025

## 🙏 Remerciements

- Flask pour le framework web
- Prometheus pour les métriques
- OWASP pour les outils de sécurité
- La communauté DevOps

---

**Note**: N'oubliez pas de remplacer `YOUR_DOCKERHUB_USERNAME` dans [k8s/deployment.yaml](k8s/deployment.yaml) par votre username Docker Hub réel avant de déployer !
