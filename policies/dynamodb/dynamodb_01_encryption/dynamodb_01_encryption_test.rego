package policies.dynamodb.dynamodb_01_encryption_test

import data.policies.dynamodb.dynamodb_01_encryption

test_dynamodb_encrypted if {
  test_input := {"name": "session-store", "encryption_enabled": true}
  count(policies.dynamodb.dynamodb_01_encryption.deny) == 0 with input as test_input
}

test_dynamodb_not_encrypted if {
  test_input := {"name": "cache-table", "encryption_enabled": false}
  count(policies.dynamodb.dynamodb_01_encryption.deny) > 0 with input as test_input
}
