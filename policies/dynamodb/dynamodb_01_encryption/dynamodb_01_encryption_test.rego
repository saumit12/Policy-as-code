package policies.dynamodb.dynamodb_01_encryption_test

import data.policies.dynamodb.dynamodb_01_encryption

test_dynamodb_encrypted {
  test_input := {"name": "session-store", "encryption_enabled": true}
  count(dynamodb_01_encryption.deny) == 0 with input as test_input
}

test_dynamodb_not_encrypted {
  test_input := {"name": "cache-table", "encryption_enabled": false}
  count(dynamodb_01_encryption.deny) > 0 with input as test_input
}
