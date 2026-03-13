data "aws_lambda_function" "demo_lambda" {
  function_name = "demo-api-lambda"
}

data "aws_caller_identity" "current" {}