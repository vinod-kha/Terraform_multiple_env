locals {
  env    = "prod"
  region = "us-east-1"

  common_tags = {
    Owner       = "DevOps"
    Environment = local.env
    ManagedBy   = "Terraform"
  }
}
