provider "aws" {
  region = local.region
}

module "dynamodb" {
  source                   = "../../modules/dynamodb"
  table_name               = var.table_name
  env                      = local.env
  billing_mode             = var.billing_mode
  read_capacity            = var.read_capacity
  write_capacity           = var.write_capacity
  hash_key                 = var.hash_key
  hash_key_type            = var.hash_key_type
  range_key                = var.range_key
  range_key_type           = var.range_key_type
  global_secondary_indexes = var.global_secondary_indexes
  tags                     = local.common_tags
}

output "prod_table_name" {
  value = module.dynamodb.table_name
}
