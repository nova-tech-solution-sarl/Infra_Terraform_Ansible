# 1. Enregistrer les décisions d'architecture

- **Statut** : Accepté
- **Date** : 2026-11-19

## Contexte

Le projet a pour but d'apprendre à déployer une application avec Terraform et Ansible. Les choix techniques se multiplient et leur justification se perd vite.

## Décision

Nous utilisons des Architecture Decision Records (ADR), stockés dans `docs/adr/`, versionnés avec le code.

## Alternatives envisagées

- Wiki externe : se désynchronise du code.
- Aucune documentation : les raisons des choix sont oubliées.

## Conséquences

Chaque décision structurante donne lieu à un court fichier relu en même temps que le code. Léger surcoût d'écriture, historique des choix conservé.
