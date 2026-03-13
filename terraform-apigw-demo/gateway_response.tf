resource "aws_api_gateway_gateway_response" "responses" {

  for_each = {
    for pair in setproduct(
      keys(local.apis),
      keys(local.gateway_responses)
    ) :

    "${pair[0]}-${pair[1]}" => {
      api_key       = pair[0]
      response_type = pair[1]
      status_code   = local.gateway_responses[pair[1]]
    }
  }

  rest_api_id   = aws_api_gateway_rest_api.api[each.value.api_key].id
  response_type = each.value.response_type
  status_code   = each.value.status_code

  response_templates = {
    "application/json" = jsonencode({
      message = "${each.value.response_type} - custom"
    })
  }

}