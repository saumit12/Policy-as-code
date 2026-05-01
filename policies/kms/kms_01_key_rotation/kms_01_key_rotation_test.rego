package policies.kms.kms_01_key_rotation_test

import data.policies.kms.kms_01_key_rotation

test_key_rotation_enabled if {
  input := {"name": "app-key", "key_rotation_enabled": true}
  count(policies.kms.kms_01_key_rotation.deny) == 0 with input as input
}

test_key_rotation_disabled if {
  input := {"name": "old-key", "key_rotation_enabled": false}
  count(policies.kms.kms_01_key_rotation.deny) > 0 with input as input
}
