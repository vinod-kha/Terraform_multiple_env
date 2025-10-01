resource "aws_iam_role" "lambda_exec" {
  name               = "${var.function_name}-execution-role-${var.env}"
  assume_role_policy = data.aws_iam_policy_document.lambda_assume_role.json

  tags = merge(
    {
      Name = "${var.function_name}-execution-role-${var.env}"
      Env  = var.env
    },
    var.tags
  )
}

data "aws_iam_policy_document" "lambda_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
  }
}

resource "aws_iam_role_policy_attachment" "lambda_basic" {
  role       = aws_iam_role.lambda_exec.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_lambda_function" "this" {
  function_name = "${var.function_name}-${var.env}"
  handler       = var.handler
  runtime       = var.runtime
  role          = aws_iam_role.lambda_exec.arn
  memory_size   = var.memory_size
  timeout       = var.timeout
  publish       = true

  filename         = var.filename
  source_code_hash = filebase64sha256(var.filename)

  environment {
    variables = var.environment_variables
  }

  tags = merge(
    {
      Name = "${var.function_name}-${var.env}"
      Env  = var.env
    },
    var.tags
  )
}
