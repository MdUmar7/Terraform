variable "s3_bucket_config" {
  description = "Configuration for the S3 bucket"
  type = object({
    bucket_name = string
    acl         = string
    versioning_enabled  = bool
    Encryption_enabled = bool
    tags        = map(string)
  })
  default = {
    bucket_name = "my-unique-bucket-name-12345"
    acl         = "private"
    versioning_enabled  = true
    Encryption_enabled  = true
    tags = {
      Environment = "Dev"
      ManagedBy   = "TerraformDemo"
    }
  }
}
