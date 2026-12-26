output "aws_account_id" {
  description = "Connected AWS account ID"
  value       = data.aws_caller_identity.current.account_id
}

output "aws_caller_arn" {
  description = "ARN of the authenticated AWS identity"
  value       = data.aws_caller_identity.current.arn
}

output "aws_region" {
  description = "Active AWS region"
  value       = data.aws_region.current.region
}
