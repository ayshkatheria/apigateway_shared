resource "aws_api_gateway_deployment" "deployment" {

  for_each = local.apis

  rest_api_id = aws_api_gateway_rest_api.api[each.key].id

  depends_on = [
    aws_api_gateway_integration.lambda,
    aws_api_gateway_gateway_response.responses
  ]

  lifecycle {
    create_before_destroy = true
  }
}


resource "aws_api_gateway_stage" "stage" {

  for_each = local.apis

  rest_api_id   = aws_api_gateway_rest_api.api[each.key].id
  deployment_id = aws_api_gateway_deployment.deployment[each.key].id
  stage_name    = "dev"
}