resource "aws_s3_bucket" "test" {
  bucket        = "tf-test-${data.aws_caller_identity.current.account_id}-${var.aws_region}"
  force_destroy = true

  tags = {
    Name      = "terraform-destroy-test"
    ManagedBy = "terraform"
  }
}

resource "aws_s3_object" "test_file" {
  bucket       = aws_s3_bucket.test.id
  key          = "test/hello.txt"
  content      = "Created by Terraform to test apply and destroy."
  content_type = "text/plain"
}
