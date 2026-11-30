output "public_ip" {
  description = "Adresse IP publique attribuée à l'instance."
  value       = aws_instance.app.public_ip
}

output "security_group_id" {
  description = "Identifiant du groupe de sécurité de l'instance."
  value       = aws_security_group.app.id
}
