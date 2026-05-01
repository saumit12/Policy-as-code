package policies.sns.sns_01_encryption_test

import data.policies.sns.sns_01_encryption

test_sns_encrypted if {
  test_input := {"name": "alerts-topic", "encryption_enabled": true}
  count(policies.sns.sns_01_encryption.deny) == 0 with input as test_input
}

test_sns_not_encrypted if {
  test_input := {"name": "critical-topic", "encryption_enabled": false}
  count(policies.sns.sns_01_encryption.deny) > 0 with input as test_input
}
