function_name = "sample-lambda"
filename      = "lambda_function_payload.zip"
handler       = "index.handler"
runtime       = "python3.9"
memory_size   = 512
timeout       = 30

environment_variables = {
  STAGE = "prod"
}
