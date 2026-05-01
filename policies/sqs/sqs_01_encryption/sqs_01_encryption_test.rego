package policies.sqs.sqs_01_encryption_test

import data.policies.sqs.sqs_01_encryption

test_sqs_encrypted {
  input := {"name": "incoming-messages", "encryption_enabled": true}
  not policies.sqs.sqs_01_encryption.deny with input as input
}

test_sqs_not_encrypted {
  input := {"name": "public-queue", "encryption_enabled": false}
  policies.sqs.sqs_01_encryption.deny with input as input
}
