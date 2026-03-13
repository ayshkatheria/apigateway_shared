locals {

  apis = {
    users_api = {
      name = "users-api"
      path = "users"
    }

    products_api = {
      name = "products-api"
      path = "products"
    }
  }

  gateway_responses = {
    DEFAULT_4XX                  = "400"
    DEFAULT_5XX                  = "500"
    UNAUTHORIZED                 = "401"
    ACCESS_DENIED                = "403"
    RESOURCE_NOT_FOUND           = "404"
    INVALID_API_KEY              = "403"
    THROTTLED                    = "429"
    MISSING_AUTHENTICATION_TOKEN = "404"
  }

}