output "api_urls" {

  value = {
    for k, v in aws_api_gateway_rest_api.api :
    k => "https://${v.id}.execute-api.us-east-1.amazonaws.com/dev/${local.apis[k].path}"
  }

}