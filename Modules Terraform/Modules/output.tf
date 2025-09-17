output "backup_storage_bucket" {
  value = module.backup_storage.bucket_id
}

output "log_storage_bucket" {
  value = module.log_storage.bucket_id
}

output "static_assets_bucket" {
  value = module.static_assets.bucket_id
}
