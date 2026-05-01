package policies.sqs.sqs_01_encryption_test

import data.policies.sqs.sqs_01_encryption

test_sqs_encrypted if {
  input := {"name": "incoming-messages", "encryption_enabled": true}
  count(policies.sqs.sqs_01_encryption.deny) == 0 with input as input
}

test_sqs_not_encrypted if {
  input := {"name": "public-queue", "encryption_enabled": false}
  count(policies.sqs.sqs_01_encryption.deny) > 0 with input as input
}
