# Infra_Terra_Ansible

Déploiement automatisé d'une application web (API Spring Boot + interface React) avec **Terraform** et **Ansible**.

![Java](https://img.shields.io/badge/Java-21-007396?logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-4.1-6DB33F?logo=springboot&logoColor=white)
![React](https://img.shields.io/badge/React-Vite-61DAFB?logo=react&logoColor=black)
![Terraform](https://img.shields.io/badge/Terraform-IaC-844FBA?logo=terraform&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-Configuration-EE0000?logo=ansible&logoColor=white)

## Table des matières

1. [Présentation](#présentation)
2. [Architecture cible](#architecture-cible)
3. [Stack technique](#stack-technique)
4. [Structure du dépôt](#structure-du-dépôt)
5. [Prérequis](#prérequis)
6. [Démarrage rapide (local)](#démarrage-rapide-local)
7. [Construction des livrables](#construction-des-livrables)
8. [API](#api)
9. [Configuration](#configuration)
10. [Déploiement](#déploiement)
11. [Feuille de route](#feuille-de-route)
12. [Documentation](#documentation)
13. [Contribuer](#contribuer)

## Présentation

Ce projet a pour finalité l'**apprentissage et la mise en œuvre opérationnelle de Terraform et d'Ansible** : provisionner une infrastructure de manière déclarative, puis la configurer et y déployer une application de façon reproductible et idempotente.

L'application déployée est volontairement minimale. Elle sert de charge de travail réaliste (deux composants, un artefact Java et des fichiers statiques) afin de se concentrer sur l'infrastructure et le processus de déploiement.

**Objectifs :**

- Provisionner un serveur et son réseau avec Terraform (`plan`, `apply`, `destroy`).
- Configurer ce serveur et déployer le backend et le frontend avec Ansible (inventaire, playbooks, rôles).
- Relier les deux outils : les sorties Terraform alimentent l'inventaire Ansible.
- Pouvoir détruire et recréer l'environnement complet en quelques commandes.

## Architecture cible

```
┌────────────┐   1. provisionne    ┌─────────────────────────────┐
│ Terraform  │ ──────────────────► │ Serveur Linux               │
└─────┬──────┘                     │                             │
      │ 2. outputs (IP)            │  Nginx :80                  │
      ▼                            │   ├─ /      → frontend      │
┌────────────┐   3. configure et   │   │            (fichiers    │
│  Ansible   │ ──── déploie ─────► │   │             statiques)  │
└────────────┘                     │   └─ /api   → backend :8080 │
                                   │               (jar, systemd)│
                                   └─────────────────────────────┘
```

> L'architecture ci-dessus est la cible. Les dossiers `terraform/` et `ansible/` seront ajoutés au fil de la [feuille de route](#feuille-de-route).

## Stack technique

| Couche            | Technologie                      | Version |
|-------------------|----------------------------------|---------|
| Backend           | Spring Boot (Web, Actuator)      | 4.1.x   |
| Langage backend   | Java                             | 21      |
| Build backend     | Maven (wrapper inclus)           | 3.9+    |
| Frontend          | React                            | Vite    |
| Build frontend    | Node.js / npm                    | 22+     |
| Infrastructure    | Terraform                        | à venir |
| Configuration     | Ansible                          | à venir |

## Structure du dépôt

```
.
├── backend/      API REST Spring Boot (Java 21), port 8080
├── frontend/     Interface React + Vite, port 5173 en développement
├── terraform/    Provisionnement de l'infrastructure (à venir)
├── ansible/      Configuration du serveur et déploiement (à venir)
└── docs/
    └── adr/      Architecture Decision Records
```

## Prérequis

| Outil       | Version minimale | Vérification        |
|-------------|------------------|---------------------|
| JDK         | 21               | `java -version`     |
| Node.js     | 22               | `node -v`           |
| npm         | 9                | `npm -v`            |
| Git         | 2.x              | `git --version`     |
| Terraform   | à venir          | `terraform -v`      |
| Ansible     | à venir          | `ansible --version` |

Une paire de clés SSH est nécessaire pour les étapes de déploiement : `ssh-keygen -t ed25519`.

## Démarrage rapide (local)

```bash
git clone https://github.com/nova-tech-solution-sarl/Infra_Terraform_Ansible.git
cd Infra_Terraform_Ansible
```

**Backend** (http://localhost:8080) :

```bash
cd backend
./mvnw spring-boot:run
```

**Frontend** (http://localhost:5173) :

```bash
cd frontend
npm install
npm run dev
```

## Construction des livrables

| Composant | Commande                                  | Résultat                                  |
|-----------|-------------------------------------------|-------------------------------------------|
| Backend   | `cd backend && ./mvnw clean package`      | `backend/target/backend-0.0.1-SNAPSHOT.jar` |
| Frontend  | `cd frontend && npm run build`            | `frontend/dist/`                          |

Ces deux livrables sont ceux que déploiera Ansible.

## API

| Méthode | Chemin             | Description              | Réponse                                   |
|---------|--------------------|--------------------------|-------------------------------------------|
| GET     | `/api/hello`       | Endpoint de test         | `{"message": "Hello depuis Spring Boot !"}` |
| GET     | `/actuator/health` | Santé de l'application   | `{"status": "UP"}`                        |

## Configuration

| Variable        | Composant | Défaut                  | Description                          |
|-----------------|-----------|-------------------------|--------------------------------------|
| `VITE_API_URL`  | Frontend  | `http://localhost:8080` | URL de base de l'API, fixée à la compilation |

Exemple : `VITE_API_URL=https://example.org npm run build`

## Déploiement

Le déploiement sera automatisé en deux temps :

1. **Terraform** crée le serveur et expose son adresse IP en sortie.
2. **Ansible** installe Java et Nginx, déploie le jar comme service `systemd` et publie le frontend.

Les commandes détaillées seront documentées ici au fur et à mesure de l'implémentation.

**Règles de sécurité :** ne jamais versionner de secrets, de fichiers d'état Terraform (`*.tfstate`) ni de variables sensibles (`*.tfvars`). Ils sont exclus par le [.gitignore](.gitignore).

## Feuille de route

- [x] Application de base : backend Spring Boot et frontend React
- [x] Documentation des décisions d'architecture (ADR)
- [ ] Choix du fournisseur d'infrastructure (ADR)
- [ ] Terraform : serveur, réseau, pare-feu et output de l'IP
- [ ] Ansible : inventaire, connexion SSH, playbook de test
- [ ] Ansible : installation de Java 21 et Nginx
- [ ] Ansible : déploiement du backend (service systemd)
- [ ] Ansible : déploiement du frontend (Nginx)
- [ ] Intégration Terraform → Ansible (inventaire généré)
- [ ] Destruction et recréation complète de l'environnement

## Documentation

Les décisions d'architecture sont consignées dans [docs/adr/](docs/adr/README.md) :

- [ADR-0001](docs/adr/0001-enregistrer-les-decisions-d-architecture.md) : enregistrer les décisions d'architecture
- [ADR-0002](docs/adr/0002-stack-spring-boot-react-vite.md) : stack Spring Boot et React
- [ADR-0003](docs/adr/0003-terraform-et-ansible.md) : répartition des rôles Terraform et Ansible

## Contribuer

1. Créer une branche depuis `main` : `git checkout -b feature/ma-fonctionnalite`
2. Commiter avec des messages explicites (`feat:`, `fix:`, `docs:`, `chore:`).
3. Consigner toute décision structurante dans un nouvel ADR.
4. Ouvrir une Pull Request vers `main`.
