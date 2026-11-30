output "bucket_name" {
  description = "Nom du bucket de stockage des fichiers."
  value       = aws_s3_bucket.files.id
}

output "instance_profile_name" {
  description = "Nom du profil IAM donnant à l'EC2 l'accès au bucket."
  value       = aws_iam_instance_profile.app.name
}
