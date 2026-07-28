resource "aws_dynamodb_table" "visitor_counter" {
  name           = "visitor_counter"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Name        = "visitor_counter"
    Environment = "production"
    Project     = "cloud-resume"
  }
}