variable "aws_region" {
  description = "AWS region for the remote state bucket and default provider config"
  type        = string
  default     = "ap-south-2"
}

variable "bootstrap_aws_profile" {
  description = "AWS CLI profile used to run the one-time bootstrap"
  type        = string
  default     = "prabhakant"
}

variable "terraform_user_name" {
  description = "Name of the dedicated IAM user for Terraform"
  type        = string
  default     = "terraform-user"
}

variable "state_bucket_prefix" {
  description = "Prefix for the globally unique Terraform state S3 bucket name"
  type        = string
  default     = "tfstate"
}

variable "github_repo" {
  description = "GitHub repository in OWNER/REPO format allowed to assume the Terraform OIDC role"
  type        = string
  default     = "prabhakantshukla/work"
}

variable "github_branch" {
  description = "GitHub branch allowed to assume the Terraform OIDC role"
  type        = string
  default     = "main"
}
