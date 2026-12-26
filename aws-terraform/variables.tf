variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "ap-south-2"
}

variable "aws_profile" {
  description = "Optional AWS CLI profile name for local runs (leave null in CI/GitHub Actions)"
  type        = string
  default     = null
}
