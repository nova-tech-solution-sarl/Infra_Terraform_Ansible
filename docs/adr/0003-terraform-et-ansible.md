# 3. Terraform pour le provisionnement, Ansible pour la configuration

- **Statut** : Accepté
- **Date** : 2026-11-19

## Contexte

Objectif du projet : apprendre à déployer avec Terraform et Ansible. Il faut clarifier le rôle de chaque outil.

## Décision

- **Terraform** (`terraform/`) crée l'infrastructure : serveur, réseau, règles de pare-feu.
- **Ansible** (`ansible/`) configure le serveur et déploie l'application : Java, Nginx, service systemd, copie du jar et du build frontend.
- Les secrets et fichiers d'état (`*.tfstate`, `*.tfvars`) ne sont jamais commités.

## Alternatives envisagées

- Terraform seul avec `user_data` : difficile à rejouer et à déboguer.
- Ansible seul : ne gère pas bien le cycle de vie de l'infrastructure.

## Conséquences

Deux outils à maîtriser, avec une frontière claire : Terraform fournit l'inventaire (IP du serveur), Ansible le consomme. Le fournisseur cloud reste à choisir (futur ADR).
