package policies.dynamodb.dynamodb_01_encryption

deny[msg] {
  not input.encryption_enabled
  msg := sprintf("DynamoDB table '%s' is not encrypted", [input.name])
}
