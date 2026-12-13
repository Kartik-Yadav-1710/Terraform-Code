resource "aws_dynamodb_table" "custom-dynamodb-table" {
  name           = "${var.custom_env}-dynamodb-table"
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "UserId"

  attribute {
    name = "UserId"
    type = "S"
  }

  tags = {
    Name        = "${var.custom_env}-dynamodb-table"
    Environment = var.custom_env
  }
}