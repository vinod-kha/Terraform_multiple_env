locals {
  env    = "dev"
  region = "us-east-1"

  common_tags = {
    Owner       = "DevOps"
    Environment = local.env
    ManagedBy   = "Terraform"
  }
}
