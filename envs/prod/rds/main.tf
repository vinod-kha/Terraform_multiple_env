provider "aws" {
  region = local.region
}

module "rds" {
  source                = "../../modules/rds"
  db_identifier         = var.db_identifier
  allocated_storage     = var.allocated_storage
  engine                = var.engine
  engine_version        = var.engine_version
  instance_class        = var.instance_class
  username              = var.username
  password              = var.password
  db_name               = var.db_name
  parameter_group_name  = var.parameter_group_name
  skip_final_snapshot   = var.skip_final_snapshot
  multi_az              = var.multi_az
  publicly_accessible   = var.publicly_accessible
  vpc_security_group_ids = var.vpc_security_group_ids
  db_subnet_group_name  = var.db_subnet_group_name
  backup_retention_period = var.backup_retention_period
  env                   = local.env
  tags                  = local.common_tags
}

output "prod_db_endpoint" {
  value = module.rds.db_endpoint
}
