output "state_bucket_name" {
  description = "S3 bucket name for Terraform remote state"
  value       = aws_s3_bucket.tfstate.bucket
}

output "state_bucket_arn" {
  description = "S3 bucket ARN for Terraform remote state"
  value       = aws_s3_bucket.tfstate.arn
}

output "terraform_user_name" {
  description = "Dedicated IAM user name for Terraform"
  value       = aws_iam_user.terraform.name
}

output "terraform_user_arn" {
  description = "Dedicated IAM user ARN for Terraform"
  value       = aws_iam_user.terraform.arn
}

output "terraform_access_key_id" {
  description = "Access key ID for the dedicated Terraform IAM user"
  value       = aws_iam_access_key.terraform.id
}

output "terraform_secret_access_key" {
  description = "Secret access key for the dedicated Terraform IAM user (stored in local bootstrap terraform.tfstate)"
  value       = aws_iam_access_key.terraform.secret
  sensitive   = true
}

output "github_actions_role_arn" {
  description = "IAM role ARN to store as the AWS_ROLE_ARN GitHub Actions repository variable"
  value       = local.enable_github_oidc ? aws_iam_role.github_actions_terraform[0].arn : null
}
