variable "project_name" {
  description = "Préfixe de nommage des ressources réseau."
  type        = string
}

variable "aws_region" {
  description = "Région AWS du VPC et de son endpoint S3."
  type        = string
}

variable "vpc_cidr" {
  description = "Bloc CIDR du VPC."
  type        = string
}

variable "subnet_cidr" {
  description = "Bloc CIDR du subnet public."
  type        = string
}
