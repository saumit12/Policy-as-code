package policies.kms.kms_01_key_rotation_test

import data.policies.kms.kms_01_key_rotation

test_key_rotation_enabled if {
  test_input := {"name": "app-key", "key_rotation_enabled": true}
  count(policies.kms.kms_01_key_rotation.deny) == 0 with input as test_input
}

test_key_rotation_disabled if {
  test_input := {"name": "old-key", "key_rotation_enabled": false}
  count(policies.kms.kms_01_key_rotation.deny) > 0 with input as test_input
}
