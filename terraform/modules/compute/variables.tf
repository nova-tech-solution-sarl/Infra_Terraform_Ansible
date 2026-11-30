variable "project_name" {
  description = "Préfixe de nommage des ressources de calcul."
  type        = string
}

variable "instance_type" {
  description = "Type d'instance EC2."
  type        = string
}

variable "root_volume_size" {
  description = "Taille du disque racine en Go."
  type        = number
}

variable "ssh_public_key_path" {
  description = "Chemin de la clé publique SSH."
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "CIDR autorisé à se connecter en SSH."
  type        = string
}

variable "vpc_id" {
  description = "VPC dans lequel créer le groupe de sécurité."
  type        = string
}

variable "subnet_id" {
  description = "Subnet public qui héberge l'instance."
  type        = string
}

variable "instance_profile_name" {
  description = "Profil IAM attaché à l'instance EC2."
  type        = string
}
