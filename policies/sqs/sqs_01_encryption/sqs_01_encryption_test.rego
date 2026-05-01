package policies.sqs.sqs_01_encryption_test

import data.policies.sqs.sqs_01_encryption

test_sqs_encrypted if {
  test_input := {"name": "incoming-messages", "encryption_enabled": true}
  count(policies.sqs.sqs_01_encryption.deny) == 0 with input as test_input
}

test_sqs_not_encrypted if {
  test_input := {"name": "public-queue", "encryption_enabled": false}
  count(policies.sqs.sqs_01_encryption.deny) > 0 with input as test_input
}
