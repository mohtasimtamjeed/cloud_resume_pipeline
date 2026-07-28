# Zip up the Python code
data "archive_file" "lambda_zip" {
  type        = "zip"
  source_file = "lambda/handler.py"
  output_path = "lambda_function.zip"
}

# Create the Lambda function
resource "aws_lambda_function" "resume_api" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "resume_visitor_counter"
  role             = aws_iam_role.lambda_role.arn
  handler          = "handler.handler"
  runtime          = "python3.12"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.visitor_counter.name
    }
  }
}