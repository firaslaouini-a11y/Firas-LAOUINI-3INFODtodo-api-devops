# 🎬 GUIDE DE DÉMONSTRATION - PRÉSENTATION FINALE

**Durée totale: 10-15 minutes + Q&A**

---

## 📋 CHECKLIST PRÉ-PRÉSENTATION (À faire 30 min avant)

### ✅ Vérifications Techniques

- [ ] Docker Desktop est lancé et fonctionne
- [ ] Environnement virtuel Python activé
- [ ] Tous les tests passent: `pytest test_app.py -v`
- [ ] Image Docker construite: `docker images | grep todo-api`
- [ ] Code sur GitHub avec commits visibles
- [ ] Pipeline CI/CD a tourné avec succès
- [ ] Minikube démarré: `minikube status`
- [ ] Application déployée sur K8s: `kubectl get all -n devops-project`

### ✅ Préparation Matérielle

- [ ] Terminaux PowerShell ouverts (au moins 2)
- [ ] VS Code ouvert avec le projet
- [ ] Navigateur avec onglets préparés:
  - GitHub repository
  - GitHub Actions (onglet)
  - Docker Hub (votre image)
  - Prometheus (http://localhost:9090)
- [ ] RAPPORT.md ouvert pour support visuel
- [ ] Bouteille d'eau à portée 💧

---

## 🎯 STRUCTURE DE LA PRÉSENTATION

### 1️⃣ INTRODUCTION (2 minutes)

**Accroche:**
> "Je vais vous présenter un projet DevOps complet qui démontre l'intégration continue, la conteneurisation et l'orchestration d'une API REST."

**Ce que vous allez montrer:**
- Une API REST fonctionnelle (Python/Flask)
- Automatisation des tests
- Conteneurisation avec Docker
- Orchestration avec Kubernetes
- Pipeline CI/CD complet

**Transition:** "Commençons par l'application elle-même..."

---

### 2️⃣ DÉMONSTRATION DE L'APPLICATION (3 minutes)

#### A. Code Source (30 secondes)

```powershell
# Dans VS Code, montrer app.py
```

**Points à mentionner:**
- "API REST avec Flask, 5 endpoints CRUD"
- "Logging structuré en JSON"
- "Métriques Prometheus intégrées"
- "Health check pour la supervision"

#### B. Tests Automatisés (1 minute)

```powershell
# Terminal 1
cd "c:\Users\aouin\OneDrive\Bureau\.vscode\Projet DEVOPS"
.\venv\Scripts\Activate.ps1
pytest test_app.py -v --cov=app
```

**Commentaire pendant l'exécution:**
> "7 tests unitaires couvrant tous les endpoints. Couverture de code à 95%."

**Pendant que les tests tournent, montrer:**
- Le fichier `test_app.py` dans VS Code
- Expliquer rapidement un test

**À la fin:**
> "Tous les tests passent. C'est la base de notre pipeline CI/CD."

#### C. Application en Action (1m30)

```powershell
# Terminal 2
python app.py

# Terminal 1 (nouveau)
# Test Health Check
curl http://localhost:5000/health

# Créer une tâche
curl -X POST http://localhost:5000/api/tasks `
  -H "Content-Type: application/json" `
  -d '{\"title\":\"Démo Présentation\",\"description\":\"Test en direct\"}'

# Récupérer toutes les tâches
curl http://localhost:5000/api/tasks
```

**Commentaire:**
> "Voici l'API en action. On crée une tâche, on la récupère. Tous les logs sont structurés en JSON pour faciliter l'analyse."

**Montrer dans Terminal 2:** Les logs JSON qui s'affichent.

**Arrêter l'app:** `Ctrl+C` dans Terminal 2

---

### 3️⃣ DOCKER - CONTENEURISATION (3 minutes)

#### A. Dockerfile (30 secondes)

```powershell
# Dans VS Code, montrer Dockerfile
```

**Points clés:**
- "Image Python officielle"
- "Multi-stage pour optimiser la taille"
- "Health check intégré"

#### B. Docker Compose avec Prometheus (2 minutes)

```powershell
# Terminal 1
docker-compose up -d

# Attendre 5 secondes
Start-Sleep -Seconds 5

# Vérifier les conteneurs
docker-compose ps

# Tester l'API
curl http://localhost:5000/health

# Montrer les métriques
curl http://localhost:5000/metrics
```

**Ouvrir navigateur:**
- http://localhost:9090 (Prometheus)
- Dans Prometheus, chercher: `flask_http_request_total`

**Commentaire:**
> "Prometheus collecte automatiquement les métriques de l'application. Nombre de requêtes, latence, erreurs... Tout est monitoré."

**Montrer un graphique dans Prometheus:**
> "On peut voir en temps réel les métriques de notre API."

#### C. Logs (30 secondes)

```powershell
docker-compose logs --tail 20
```

**Commentaire:**
> "Tous les logs sont centralisés et structurés, prêts pour une solution comme ELK ou Grafana Loki."

---

### 4️⃣ KUBERNETES - ORCHESTRATION (3 minutes)

```powershell
# Vérifier que Minikube tourne
minikube status

# Montrer les ressources Kubernetes
kubectl get all -n devops-project

# Détails du déploiement
kubectl describe deployment todo-api -n devops-project
```

**Points à mentionner en montrant le deployment:**
- "2 réplicas pour la haute disponibilité"
- "Liveness et readiness probes"
- "Limites de ressources (CPU/Mémoire)"

```powershell
# Montrer les pods
kubectl get pods -n devops-project

# Logs d'un pod
kubectl logs -n devops-project <POD_NAME> --tail=10

# Accéder au service
minikube service todo-api-service -n devops-project
```

**Dans VS Code, montrer rapidement:**
- `k8s/deployment.yaml` → Configuration du déploiement
- `k8s/service.yaml` → Exposition via NodePort

**Commentaire:**
> "Kubernetes gère automatiquement la distribution du trafic, le redémarrage des pods défaillants, et l'auto-scaling si configuré."

---

### 5️⃣ CI/CD - GITHUB ACTIONS (2 minutes)

**Ouvrir GitHub dans le navigateur:**

1. **Montrer le repository:**
   - "Code source versionné avec Git"
   - "Commits avec messages conventionnels"

2. **Onglet Actions:**
   - Montrer le workflow qui a tourné
   - Cliquer sur le dernier workflow
   - Montrer les 5 jobs:
     - ✅ Test
     - ✅ SAST (Sécurité statique)
     - ✅ Build (Image Docker)
     - ✅ DAST (Sécurité dynamique)
     - ✅ Deploy (Notification)

**Commentaire:**
> "À chaque push, le pipeline s'exécute automatiquement. Tests, analyses de sécurité, build Docker, tout est automatisé. Si un test échoue, le build ne se fait pas."

**Dans VS Code, montrer `.github/workflows/ci-cd.yml`:**
- Expliquer rapidement la structure en 5 jobs
- Mentionner les secrets GitHub pour Docker Hub

---

### 6️⃣ SÉCURITÉ (1 minute)

**Points à mentionner:**

```powershell
# Si le temps permet, montrer
bandit -r app.py
```

**Dans le pipeline GitHub Actions:**
> "SAST avec Bandit analyse le code pour trouver des vulnérabilités. DAST avec OWASP ZAP teste l'application déployée."

**Dans Docker:**
> "Image basée sur Python slim pour réduire la surface d'attaque."

**Dans Kubernetes:**
> "Namespace isolé, limites de ressources, health checks."

---

### 7️⃣ OBSERVABILITÉ (1 minute)

**Récapitulatif:**
- **Logs:** JSON structuré, trace ID sur chaque requête
- **Métriques:** Prometheus collecte automatiquement
- **Traces:** Trace ID dans les headers HTTP

**Montrer rapidement dans Prometheus:**
- Graphique de métriques
- "Prêt pour Grafana dashboards"

---

### 8️⃣ CONCLUSION (1 minute)

**Résumé:**
> "En résumé, ce projet démontre un workflow DevOps complet:"

- ✅ **Développement:** API REST documentée et testée
- ✅ **Tests:** Automatisés avec 95% de couverture
- ✅ **Conteneurisation:** Docker et Docker Compose
- ✅ **Orchestration:** Kubernetes avec haute disponibilité
- ✅ **CI/CD:** Pipeline automatisé avec GitHub Actions
- ✅ **Sécurité:** SAST et DAST intégrés
- ✅ **Observabilité:** Logs, métriques, traces

**Message final:**
> "Ce projet est production-ready et suit les best practices DevOps. Toute modification est testée, sécurisée et déployée automatiquement."

---

## 🎤 QUESTIONS FRÉQUENTES (Préparez vos réponses)

### Q: Pourquoi Docker?
**R:** Portabilité, isolation, reproductibilité. "Ça marche sur ma machine" n'est plus un problème.

### Q: Pourquoi Kubernetes?
**R:** Orchestration, auto-scaling, self-healing, rolling updates sans downtime.

### Q: Comment gérez-vous les secrets?
**R:** GitHub Secrets pour CI/CD. En prod, on utiliserait Kubernetes Secrets ou un vault comme HashiCorp Vault.

### Q: Et la base de données?
**R:** Actuellement en mémoire pour la démo. En production, on utiliserait PostgreSQL ou MongoDB avec volumes persistants Kubernetes.

### Q: Monitoring en production?
**R:** Prometheus + Grafana pour les métriques, ELK Stack pour les logs, Jaeger pour le tracing distribué.

### Q: Combien de temps pour ce projet?
**R:** Le code initial quelques heures. La vraie valeur est dans l'infrastructure et l'automatisation DevOps.

### Q: Scalabilité?
**R:** Kubernetes peut auto-scale les pods. Horizontal Pod Autoscaler (HPA) basé sur CPU/mémoire ou métriques custom.

### Q: Sécurité en production?
**R:** 
- TLS/HTTPS obligatoire
- Authentification JWT
- Rate limiting
- Network policies Kubernetes
- Image scanning régulier
- Secrets management approprié

---

## 🚨 PLAN B - EN CAS DE PROBLÈME

### Si Docker ne démarre pas:
> "Je vais vous montrer l'architecture dans les fichiers YAML et les captures d'écran."

### Si Kubernetes plante:
> "Voici la configuration Kubernetes que j'ai testée précédemment. Les pods tournaient avec 2 réplicas."

### Si l'API ne répond pas:
> "Voici les tests automatisés qui prouvent que l'API fonctionne. Et voici les logs de la dernière exécution."

### Si Internet coupe:
> "Tout est en local. Je peux vous montrer le code, les tests, Docker en local, et Minikube."

---

## 💡 CONSEILS POUR LA PRÉSENTATION

### ✅ À FAIRE:
- Parler clairement et pas trop vite
- Expliquer ce que vous tapez avant de le taper
- Montrer de l'enthousiasme pour la technologie
- Utiliser des analogies si besoin
- Respirer et sourire 😊

### ❌ À ÉVITER:
- Lire vos notes
- Dire "euh..." trop souvent (respirez à la place)
- Paniquer si quelque chose ne marche pas
- Taper en silence sans expliquer
- Aller trop vite

### 🎯 ASTUCES:
- **Pratiquez 3-4 fois avant** pour être fluide
- **Chronométrez-vous** pour respecter les 15 minutes
- **Préparez votre environnement** la veille
- **Fermez les applications inutiles** (notifications, etc.)
- **Ayez un plan B** pour chaque démo

---

## 📊 TIMING IDÉAL

| Section | Temps | Temps cumulé |
|---------|-------|--------------|
| Introduction | 2 min | 2 min |
| Application + Tests | 3 min | 5 min |
| Docker | 3 min | 8 min |
| Kubernetes | 3 min | 11 min |
| CI/CD | 2 min | 13 min |
| Sécurité + Observabilité | 2 min | 15 min |
| Conclusion | 1 min | 16 min |
| **Marge de sécurité** | +2 min | **18 min** |

---

## 🎬 SCRIPT DE TEST COMPLET

**Utilisez ce script pour tester votre démo entière:**

```powershell
# Démo complète (exécutez 2-3 fois avant présentation)

Write-Host "=== DÉMARRAGE DÉMO ===" -ForegroundColor Cyan

# 1. Tests
Write-Host "`n1. Tests..." -ForegroundColor Yellow
.\venv\Scripts\Activate.ps1
pytest test_app.py -v --cov=app

# 2. Application locale
Write-Host "`n2. Application locale..." -ForegroundColor Yellow
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD'; .\venv\Scripts\Activate.ps1; python app.py"
Start-Sleep -Seconds 3
curl http://localhost:5000/health
curl -X POST http://localhost:5000/api/tasks -H "Content-Type: application/json" -d '{\"title\":\"Test\"}'

# 3. Docker Compose
Write-Host "`n3. Docker Compose..." -ForegroundColor Yellow
docker-compose up -d
Start-Sleep -Seconds 5
docker-compose ps
curl http://localhost:5000/metrics

# 4. Kubernetes
Write-Host "`n4. Kubernetes..." -ForegroundColor Yellow
kubectl get all -n devops-project

Write-Host "`n=== DÉMO TERMINÉE ===" -ForegroundColor Green
Write-Host "Temps écoulé: vérifiez votre chronomètre!" -ForegroundColor Yellow
```

---

## 📞 DERNIER CONSEIL

**La veille de la présentation:**
1. Testez tout une dernière fois
2. Dormez bien (7-8h)
3. Arrivez en avance (15-20 min)
4. Respirez profondément avant de commencer

**Vous allez assurer! 💪🚀**

Bonne chance pour votre présentation! 🎉
