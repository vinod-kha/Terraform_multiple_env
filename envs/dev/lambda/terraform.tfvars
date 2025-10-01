function_name = "sample-lambda"
filename      = "lambda_function_payload.zip"
handler       = "index.handler"
runtime       = "python3.9"
memory_size   = 128
timeout       = 10

environment_variables = {
  STAGE = "dev"
}
