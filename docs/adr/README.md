# Architecture Decision Records (ADR)

Ce dossier recense les décisions d'architecture du projet, une par fichier, au format [MADR](https://adr.github.io/madr/) simplifié.

## Règles

- Un fichier par décision : `NNNN-titre-en-kebab-case.md` (numéro séquentiel sur 4 chiffres).
- Un ADR accepté ne se modifie pas : si la décision change, on crée un nouvel ADR qui remplace l'ancien (statut `Remplacé par ADR-XXXX`).
- Statuts possibles : `Proposé`, `Accepté`, `Rejeté`, `Déprécié`, `Remplacé`.
- Copier [template.md](template.md) pour en créer un nouveau, puis l'ajouter à l'index ci-dessous.

## Index

| N°   | Titre                                                  | Statut  |
|------|--------------------------------------------------------|---------|
| 0001 | [Enregistrer les décisions d'architecture](0001-enregistrer-les-decisions-d-architecture.md) | Accepté |
| 0002 | [Stack applicative : Spring Boot 21 + React Vite](0002-stack-spring-boot-react-vite.md) | Accepté |
| 0003 | [Terraform pour le provisionnement, Ansible pour la configuration](0003-terraform-et-ansible.md) | Accepté |
