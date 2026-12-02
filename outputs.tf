output "s3_bucket_name" {
  description = "Name of the created S3 bucket"
  value       = aws_s3_bucket.assignment4.bucket
}
output "deployment_environment" {
  description = "Environment deployed"
  value       = var.environment
}
