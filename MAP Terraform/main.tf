resource "aws_s3_bucket" "example" {
  for_each = var.bucket_names
  bucket   = each.value
}