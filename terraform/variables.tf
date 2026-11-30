variable "project_name" {
  description = "Nom du projet, utilisé pour nommer et étiqueter les ressources."
  type        = string
  default     = "infra-terra-ansible"
}

variable "aws_region" {
  description = "Région AWS Europe de déploiement."
  type        = string
  default     = "eu-west-3"
}

variable "vpc_cidr" {
  description = "Bloc CIDR du VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "Bloc CIDR du subnet public qui héberge l'instance EC2."
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "Type d'instance EC2."
  type        = string
  default     = "t3.small"
}

variable "root_volume_size" {
  description = "Taille du disque racine en Go."
  type        = number
  default     = 20
}

variable "ssh_public_key_path" {
  description = "Chemin de la clé publique SSH installée sur le serveur."
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}

variable "ssh_private_key_path" {
  description = "Chemin de la clé privée SSH utilisée par Ansible."
  type        = string
  default     = "~/.ssh/id_ed25519"
}

variable "allowed_ssh_cidr" {
  description = "Plage CIDR autorisée à se connecter en SSH, par exemple 203.0.113.10/32."
  type        = string

  validation {
    condition     = can(cidrhost(var.allowed_ssh_cidr, 0))
    error_message = "allowed_ssh_cidr doit être un CIDR valide."
  }
}
