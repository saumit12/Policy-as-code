package policies.sns.sns_01_encryption_test

import data.policies.sns.sns_01_encryption

test_sns_encrypted {
  input := {"name": "alerts-topic", "encryption_enabled": true}
  not policies.sns.sns_01_encryption.deny with input as input
}

test_sns_not_encrypted {
  input := {"name": "critical-topic", "encryption_enabled": false}
  policies.sns.sns_01_encryption.deny with input as input
}
