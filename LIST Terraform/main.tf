resource "aws_s3_bucket" "example" {
  count  = length(var.bucket_names)
  bucket = var.bucket_names[count.index]
}