resource "aws_s3_bucket" "example" {
  for_each = var.bucket_names
  bucket   = each.value

  tags = {
    Name = each.key
  }

  versioning {
    enabled = true
  }

  

  acl = "public-read"
}

resource "aws_s3_bucket_public_access_block" "example" {
  for_each                = var.bucket_names
  bucket                  = aws_s3_bucket.example[each.key].id
  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}