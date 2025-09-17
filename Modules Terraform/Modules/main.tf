provider "aws" {
  region = var.region
}

module "backup_storage" {
  source      = "./backup-storage"
  bucket_name = "${var.project}-backup-storage"
  environment = var.environment
  purpose     = "backup"
}

module "log_storage" {
  source      = "./log-storage"
  bucket_name = "${var.project}-log-storage"
  environment = var.environment
  purpose     = "logs"
}

module "static_assets" {
  source      = "./static-assets"
  bucket_name = "${var.project}-static-assets"
  environment = var.environment
  purpose     = "static"
}
