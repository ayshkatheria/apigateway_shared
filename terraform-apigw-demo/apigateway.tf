resource "aws_api_gateway_rest_api" "api" {

  for_each = local.apis

  name = each.value.name
}


resource "aws_api_gateway_resource" "resource" {

  for_each = local.apis

  rest_api_id = aws_api_gateway_rest_api.api[each.key].id
  parent_id   = aws_api_gateway_rest_api.api[each.key].root_resource_id
  path_part   = each.value.path
}


resource "aws_api_gateway_method" "method" {

  for_each = local.apis

  rest_api_id   = aws_api_gateway_rest_api.api[each.key].id
  resource_id   = aws_api_gateway_resource.resource[each.key].id
  http_method   = "GET"
  authorization = "NONE"
}


resource "aws_api_gateway_integration" "lambda" {

  for_each = local.apis

  rest_api_id = aws_api_gateway_rest_api.api[each.key].id
  resource_id = aws_api_gateway_resource.resource[each.key].id
  http_method = aws_api_gateway_method.method[each.key].http_method

  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = data.aws_lambda_function.demo_lambda.invoke_arn
}


resource "aws_lambda_permission" "apigw" {

  statement_id  = "AllowAllApiGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = "demo-api-lambda"
  principal     = "apigateway.amazonaws.com"

  source_arn = "arn:aws:execute-api:us-east-1:${data.aws_caller_identity.current.account_id}:*/*/*"
}