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

output "test_bucket_name" {
  description = "Test S3 bucket name for apply/destroy verification"
  value       = aws_s3_bucket.test.bucket
}

output "test_object_key" {
  description = "Test S3 object key inside the test bucket"
  value       = aws_s3_object.test_file.key
}
