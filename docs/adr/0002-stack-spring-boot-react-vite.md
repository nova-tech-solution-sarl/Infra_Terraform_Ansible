# 2. Stack applicative : Spring Boot (Java 21) + React (Vite)

- **Statut** : Accepté
- **Date** : 2026-11-19

## Contexte

Il faut une application simple mais réaliste à déployer : une API et une interface web, séparées pour travailler plusieurs cibles de déploiement.

## Décision

- `backend/` : Spring Boot 4.x, Java 21, Maven, avec Actuator pour les health checks.
- `frontend/` : React construit avec Vite ; l'URL de l'API est configurée par `VITE_API_URL`.

## Alternatives envisagées

- Monolithe Spring servant le frontend : moins représentatif d'un déploiement à deux composants.
- Next.js : plus lourd que nécessaire pour l'objectif.

## Conséquences

Deux artefacts à déployer : un jar exécutable (backend) et des fichiers statiques (frontend, servis par exemple par Nginx). Il faudra gérer le CORS et l'URL de l'API selon l'environnement.
