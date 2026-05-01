package policies.dynamodb.dynamodb_01_encryption_test

import data.policies.dynamodb.dynamodb_01_encryption

test_dynamodb_encrypted {
  input := {"name": "session-store", "encryption_enabled": true}
  not policies.dynamodb.dynamodb_01_encryption.deny with input as input
}

test_dynamodb_not_encrypted {
  input := {"name": "cache-table", "encryption_enabled": false}
  policies.dynamodb.dynamodb_01_encryption.deny with input as input
}
