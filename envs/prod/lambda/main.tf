provider "aws" {
  region = local.region
}

module "lambda" {
  source  = "../../modules/lambda"
  function_name        = var.function_name
  filename             = var.filename
  handler              = var.handler
  runtime              = var.runtime
  memory_size          = var.memory_size
  timeout              = var.timeout
  environment_variables = var.environment_variables
  env                  = local.env
  tags                 = local.common_tags
}

output "prod_lambda_arn" {
  value = module.lambda.lambda_function_arn
}
