provider "aws" {
  region = "us-east-1"
}

# ✅ Create S3 Bucket
resource "aws_s3_bucket" "my_bucket" {
  bucket = "umar-simple-s3-demo"   # must be globally unique

  tags = {
    Name = "MySimpleS3Bucket"
    Env  = "Dev"
  }
}

# ✅ Attach ACL to the bucket
#resource "aws_s3_bucket_acl" "my_bucket_acl" {
#  bucket = aws_s3_bucket.my_bucket.id
#  acl    = "private"   # options: private, public-read, public-read-write, authenticated-read
#}