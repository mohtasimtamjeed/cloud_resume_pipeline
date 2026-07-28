# HTTP API Gateway
resource "aws_apigatewayv2_api" "resume_api" {
  name          = "resume_http_api"
  protocol_type = "HTTP"
  description   = "API for resume visitor counter"
}

# Integration (connects the API route to your Lambda)
resource "aws_apigatewayv2_integration" "resume_integration" {
  api_id             = aws_apigatewayv2_api.resume_api.id
  integration_type   = "AWS_PROXY"
  integration_method = "POST"
  integration_uri    = aws_lambda_function.resume_api.invoke_arn
}

# Route: GET /count
resource "aws_apigatewayv2_route" "resume_route" {
  api_id    = aws_apigatewayv2_api.resume_api.id
  route_key = "GET /count"
  target    = "integrations/${aws_apigatewayv2_integration.resume_integration.id}"
}

# Stage: Auto-deploy to $default stage
resource "aws_apigatewayv2_stage" "resume_stage" {
  api_id      = aws_apigatewayv2_api.resume_api.id
  name        = "$default"
  auto_deploy = true
}

# Permission: Allow API Gateway to invoke your Lambda
resource "aws_lambda_permission" "apigw_lambda_permission" {
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.resume_api.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.resume_api.execution_arn}/*/*"
}

# Output the API endpoint (you'll need this for the frontend)
output "api_endpoint" {
  value = aws_apigatewayv2_api.resume_api.api_endpoint
}