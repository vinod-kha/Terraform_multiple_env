provider "aws" {
  region = local.region
}

module "s3" {
  source           = "../../modules/s3"
  bucket_name      = var.bucket_name
  env              = local.env
  enable_versioning = var.enable_versioning
  tags             = local.common_tags
}

output "prod_bucket_name" {
  value = module.s3.bucket_id
}
