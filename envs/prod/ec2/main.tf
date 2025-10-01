provider "aws" {
  region = local.region
}

module "ec2" {
  source        = "../../modules/ec2"
  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_name
  instance_name = "${local.env}-ec2"
  env           = local.env
  tags          = local.common_tags
}

output "prod_ec2_public_ip" {
  value = module.ec2.public_ip
}
