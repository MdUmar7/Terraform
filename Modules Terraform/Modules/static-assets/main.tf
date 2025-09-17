resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  # Recommended: Disable ACLs

  tags = {
    Name        = var.bucket_name
    Environment = var.environment
    Purpose     = var.purpose
  }
}
