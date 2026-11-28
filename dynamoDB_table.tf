resource "aws_dynamodb_table" "tT_lock" {
  name           = "teflon_lock"
  read_capacity  = 7
  write_capacity = 7
  hash_key       = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
  tags = {
    Name        = "dynamodb-table-1"
    Environment = "production"
  }
}