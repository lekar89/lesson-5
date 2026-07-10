output "s3_bucket_name" {
  description = "Назва S3-бакета для зберігання Terraform state"
  value       = aws_s3_bucket.terraform_state.bucket
}

output "s3_bucket_arn" {
  description = "ARN S3-бакета Terraform state"
  value       = aws_s3_bucket.terraform_state.arn
}

output "dynamodb_table_name" {
  description = "Назва DynamoDB таблиці для Terraform state locking"
  value       = aws_dynamodb_table.terraform_locks.name
}

output "dynamodb_table_arn" {
  description = "ARN DynamoDB таблиці для Terraform state locking"
  value       = aws_dynamodb_table.terraform_locks.arn
}