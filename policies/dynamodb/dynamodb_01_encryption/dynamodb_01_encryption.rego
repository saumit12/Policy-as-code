package policies.dynamodb.dynamodb_01_encryption

deny contains msg if {
  not input.encryption_enabled
  msg := sprintf("DynamoDB table '%s' is not encrypted", [input.name])
}
