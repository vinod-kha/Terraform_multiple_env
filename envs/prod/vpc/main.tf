provider "aws" {
  region = local.region
}

module "vpc" {
  source          = "../../modules/vpc"
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  azs             = var.azs
  env             = local.env
  tags            = local.common_tags
}

output "prod_vpc_id" {
  value = module.vpc.vpc_id
}
