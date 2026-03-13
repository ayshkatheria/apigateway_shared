# lambda function code 

# Function Name "demo-api-lambda"

```
import json

def lambda_handler(event, context):

    path = event.get("path", "")

    return {
        "statusCode": 200,
        "body": json.dumps({
            "message": "API working",
            "path": path,
            "method": event.get("httpMethod")
        })
    }
```
