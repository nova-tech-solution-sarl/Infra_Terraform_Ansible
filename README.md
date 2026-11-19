# Infra_Terra_Ansible

Projet pour apprendre à déployer avec Terraform et Ansible.

- `backend/` : Spring Boot 4 (Java 21) — `./mvnw spring-boot:run` (port 8080)
- `frontend/` : React + Vite — `npm install && npm run dev` (port 5173)
- Endpoint de test : `GET http://localhost:8080/api/hello`

Étapes suivantes : `terraform/` (provisionner le serveur) puis `ansible/` (le configurer et déployer l'app).
