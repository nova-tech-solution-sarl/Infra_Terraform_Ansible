output "public_ip" {
  description = "Adresse IP publique attribuée à l'instance, si disponible."
  value       = module.compute.public_ip != "" ? module.compute.public_ip : null
}

output "ssh_command" {
  description = "Commande SSH directe, uniquement si une IP publique est attribuée."
  value       = module.compute.public_ip != "" ? "ssh -i ${local.ssh_private_key} ubuntu@${module.compute.public_ip}" : null
}

output "app_url" {
  description = "URL HTTP de l'application, uniquement si une IP publique est attribuée."
  value       = module.compute.public_ip != "" ? "http://${module.compute.public_ip}" : null
}

output "s3_bucket_name" {
  description = "Nom du bucket S3 des fichiers."
  value       = module.storage.bucket_name
}

output "security_group_id" {
  description = "Identifiant du groupe de sécurité de l'instance."
  value       = module.compute.security_group_id
}

output "vpc_id" {
  description = "Identifiant du VPC créé."
  value       = module.network.vpc_id
}

output "subnet_id" {
  description = "Identifiant du subnet public créé."
  value       = module.network.subnet_id
}
