# 🚀 Instructions pour Finaliser le Projet

## ✅ Étapes Complétées

- ✅ Environnement virtuel Python créé
- ✅ Dépendances installées
- ✅ Tests réussis (7/7 tests passent avec 95% de couverture)
- ✅ Repository Git initialisé avec premier commit

---

## 📋 Étapes Suivantes (À FAIRE)

### 1️⃣ Créer le Repository GitHub (5 minutes)

1. Aller sur **https://github.com**
2. Cliquer sur **"New Repository"** (bouton vert)
3. Configurer:
   - **Repository name**: `devops-todo-api`
   - **Description**: `Projet DevOps - API REST Todo avec Docker, Kubernetes, CI/CD`
   - **Visibilité**: Public
   - ⚠️ **NE COCHER AUCUNE OPTION** (pas de README, pas de .gitignore, pas de license)
4. Cliquer sur **"Create repository"**

### 2️⃣ Pousser le Code vers GitHub

```powershell
cd "c:\Users\aouin\OneDrive\Bureau\.vscode\Projet DEVOPS"

# Ajouter le remote (remplacez VOTRE_USERNAME par votre nom d'utilisateur GitHub)
git remote add origin https://github.com/VOTRE_USERNAME/devops-todo-api.git

# Renommer la branche en main
git branch -M main

# Pousser le code
git push -u origin main
```

---

### 3️⃣ Créer un Compte Docker Hub (5 minutes)

1. Aller sur **https://hub.docker.com**
2. Cliquer sur **"Sign Up"**
3. Créer un compte gratuit
4. **Noter votre username Docker Hub** (vous en aurez besoin)

### 4️⃣ Configurer les Secrets GitHub (3 minutes)

1. Sur votre repo GitHub, aller dans **Settings** > **Secrets and variables** > **Actions**
2. Cliquer sur **"New repository secret"**
3. Créer 2 secrets:
   - **Name**: `DOCKER_USERNAME` → **Value**: votre username Docker Hub
   - **Name**: `DOCKER_PASSWORD` → **Value**: votre mot de passe Docker Hub

---

### 5️⃣ Tester Docker Localement

```powershell
cd "c:\Users\aouin\OneDrive\Bureau\.vscode\Projet DEVOPS"

# Builder l'image Docker
docker build -t todo-api:local .

# Tester l'image
docker run -d -p 5000:5000 --name todo-api-test todo-api:local

# Tester l'API
curl http://localhost:5000/health

# Stopper et supprimer le conteneur
docker stop todo-api-test
docker rm todo-api-test
```

### 6️⃣ Tester Docker Compose

```powershell
# Lancer l'application + Prometheus
docker-compose up -d

# Vérifier que ça fonctionne
curl http://localhost:5000/health
curl http://localhost:9090  # Prometheus

# Voir les logs
docker-compose logs -f

# Arrêter
docker-compose down
```

---

### 7️⃣ Installer Kubernetes Local (Minikube)

```powershell
# Installer Minikube
winget install Kubernetes.minikube

# Démarrer Minikube
minikube start

# Vérifier
kubectl get nodes
```

### 8️⃣ Déployer sur Kubernetes

```powershell
cd "c:\Users\aouin\OneDrive\Bureau\.vscode\Projet DEVOPS"

# Créer le namespace
kubectl apply -f k8s/namespace.yaml

# ⚠️ IMPORTANT: Modifier k8s/deployment.yaml
# Remplacer YOUR_DOCKERHUB_USERNAME par votre username

# Déployer l'application
kubectl apply -f k8s/deployment.yaml -n devops-project
kubectl apply -f k8s/service.yaml -n devops-project

# Vérifier le déploiement
kubectl get pods -n devops-project
kubectl get services -n devops-project

# Accéder à l'application
minikube service todo-api-service -n devops-project
```

---

### 9️⃣ Pousser l'Image Docker

```powershell
# Se connecter à Docker Hub
docker login

# Tag l'image
docker tag todo-api:local VOTRE_USERNAME/todo-api:latest

# Pousser l'image
docker push VOTRE_USERNAME/todo-api:latest
```

### 🔟 Vérifier le Pipeline CI/CD

Une fois que vous avez poussé le code sur GitHub avec les secrets configurés:

1. Aller sur votre repo GitHub
2. Cliquer sur l'onglet **"Actions"**
3. Vous devriez voir le workflow **"CI/CD Pipeline"** en cours d'exécution
4. Attendez que tous les jobs soient verts ✅

---

## 🎤 Préparer la Présentation

1. Lire le fichier [RAPPORT.md](RAPPORT.md) - C'est votre support de présentation
2. Préparer une démo en suivant [COMMANDES.md](COMMANDES.md)
3. Tester votre démo plusieurs fois

### Script de Démo Recommandé

```powershell
# 1. Montrer l'application locale
python app.py
# Dans un autre terminal: tester l'API

# 2. Montrer Docker
docker-compose up -d
# Accéder à Prometheus: http://localhost:9090

# 3. Montrer Kubernetes
kubectl get all -n devops-project
minikube service todo-api-service -n devops-project

# 4. Montrer GitHub Actions
# Ouvrir le navigateur sur votre repo GitHub, onglet Actions
```

---

## 📊 Checklist Finale

Avant la présentation, vérifiez que:

- [ ] Le code est sur GitHub
- [ ] Les tests passent (7/7)
- [ ] L'image Docker est sur Docker Hub
- [ ] Le pipeline CI/CD fonctionne (tous les jobs verts)
- [ ] L'application fonctionne en local
- [ ] L'application fonctionne avec Docker Compose
- [ ] L'application fonctionne sur Kubernetes
- [ ] Vous avez préparé votre démo
- [ ] Vous avez lu le RAPPORT.md

---

## 🆘 En Cas de Problème

Consultez [FAQ.md](FAQ.md) qui contient 100+ questions/réponses.

### Problèmes Courants

**Git push échoue?**
```powershell
git remote -v  # Vérifier le remote
git remote set-url origin https://github.com/VOTRE_USERNAME/devops-todo-api.git
```

**Docker build échoue?**
- Vérifier que Docker Desktop est lancé
- Vérifier les logs: `docker logs <container_id>`

**Kubernetes ne démarre pas?**
```powershell
minikube status
minikube start --driver=docker
```

**Pipeline CI/CD échoue?**
- Vérifier que les secrets sont bien configurés
- Vérifier les logs dans l'onglet Actions

---

## 📚 Documentation Complète

- [START_ICI.md](START_ICI.md) - Guide de démarrage
- [PLAN_ACTION.md](PLAN_ACTION.md) - Plan 10 jours détaillé
- [GUIDE_COMPLET.md](GUIDE_COMPLET.md) - Guide exhaustif
- [COMMANDES.md](COMMANDES.md) - Toutes les commandes
- [FAQ.md](FAQ.md) - Questions/Réponses
- [RAPPORT.md](RAPPORT.md) - Rapport final pour présentation

---

## 🎯 Objectif Final

**Vous devez être capable de:**
1. Expliquer ce qu'est DevOps
2. Montrer votre API qui fonctionne
3. Expliquer Docker et montrer votre image
4. Expliquer Kubernetes et montrer votre déploiement
5. Expliquer le CI/CD et montrer votre pipeline
6. Répondre aux questions

**Temps de présentation estimé**: 10-15 minutes + Q&A

---

## 💡 Conseil Final

**Ne paniquez pas!** Tout est déjà préparé. Suivez les étapes une par une, testez chaque élément, et vous serez prêt(e) pour la présentation. 🚀

Bon courage! 💪
