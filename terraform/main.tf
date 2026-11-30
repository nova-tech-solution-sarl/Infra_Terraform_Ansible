terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

locals {
  name_prefix = var.project_name
  common_tags = {
    Project   = local.name_prefix
    ManagedBy = "terraform"
  }
  ssh_private_key = pathexpand(var.ssh_private_key_path)
}

module "network" {
  source = "./modules/network"

  project_name = local.name_prefix
  aws_region   = var.aws_region
  vpc_cidr     = var.vpc_cidr
  subnet_cidr  = var.subnet_cidr
}

module "storage" {
  source = "./modules/storage"

  project_name = local.name_prefix
}

module "compute" {
  source = "./modules/compute"

  project_name          = local.name_prefix
  instance_type         = var.instance_type
  root_volume_size      = var.root_volume_size
  ssh_public_key_path   = var.ssh_public_key_path
  allowed_ssh_cidr      = var.allowed_ssh_cidr
  vpc_id                = module.network.vpc_id
  subnet_id             = module.network.subnet_id
  instance_profile_name = module.storage.instance_profile_name
}

resource "local_file" "ansible_inventory" {
  filename        = "${path.module}/../ansible/inventory/hosts.yml"
  file_permission = "0644"
  content = templatefile("${path.module}/templates/inventory.yml.tftpl", {
    host            = module.compute.public_ip
    ssh_user        = "ubuntu"
    ssh_private_key = local.ssh_private_key
    s3_bucket       = module.storage.bucket_name
    aws_region      = var.aws_region
  })
}

# Conserve l'état Terraform si les ressources créées avant la modularisation
# existent déjà. Terraform les déplacera sous leurs nouveaux modules.
moved {
  from = aws_vpc.main
  to   = module.network.aws_vpc.main
}

moved {
  from = aws_subnet.public
  to   = module.network.aws_subnet.public
}

moved {
  from = aws_internet_gateway.main
  to   = module.network.aws_internet_gateway.main
}

moved {
  from = aws_route_table.public
  to   = module.network.aws_route_table.public
}

moved {
  from = aws_route_table_association.public
  to   = module.network.aws_route_table_association.public
}

moved {
  from = aws_vpc_endpoint.s3
  to   = module.network.aws_vpc_endpoint.s3
}

moved {
  from = aws_key_pair.deployer
  to   = module.compute.aws_key_pair.deployer
}

moved {
  from = aws_security_group.app
  to   = module.compute.aws_security_group.app
}

moved {
  from = aws_vpc_security_group_ingress_rule.ssh
  to   = module.compute.aws_vpc_security_group_ingress_rule.ssh
}

moved {
  from = aws_vpc_security_group_ingress_rule.http
  to   = module.compute.aws_vpc_security_group_ingress_rule.http
}

moved {
  from = aws_vpc_security_group_ingress_rule.https
  to   = module.compute.aws_vpc_security_group_ingress_rule.https
}

moved {
  from = aws_vpc_security_group_egress_rule.all
  to   = module.compute.aws_vpc_security_group_egress_rule.all
}

moved {
  from = aws_instance.app
  to   = module.compute.aws_instance.app
}

moved {
  from = random_id.bucket_suffix
  to   = module.storage.random_id.bucket_suffix
}

moved {
  from = aws_s3_bucket.files
  to   = module.storage.aws_s3_bucket.files
}

moved {
  from = aws_s3_bucket_public_access_block.files
  to   = module.storage.aws_s3_bucket_public_access_block.files
}

moved {
  from = aws_s3_bucket_versioning.files
  to   = module.storage.aws_s3_bucket_versioning.files
}

moved {
  from = aws_s3_bucket_server_side_encryption_configuration.files
  to   = module.storage.aws_s3_bucket_server_side_encryption_configuration.files
}

moved {
  from = aws_s3_bucket_ownership_controls.files
  to   = module.storage.aws_s3_bucket_ownership_controls.files
}

moved {
  from = aws_iam_role.app
  to   = module.storage.aws_iam_role.app
}

moved {
  from = aws_iam_role_policy.s3_access
  to   = module.storage.aws_iam_role_policy.s3_access
}

moved {
  from = aws_iam_instance_profile.app
  to   = module.storage.aws_iam_instance_profile.app
}

moved {
  from = aws_s3_bucket_lifecycle_configuration.files
  to   = module.storage.aws_s3_bucket_lifecycle_configuration.files
}
