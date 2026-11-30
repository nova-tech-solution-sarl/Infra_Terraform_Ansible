output "vpc_id" {
  description = "Identifiant du VPC."
  value       = aws_vpc.main.id
}

output "subnet_id" {
  description = "Identifiant du subnet public."
  value       = aws_subnet.public.id
}
