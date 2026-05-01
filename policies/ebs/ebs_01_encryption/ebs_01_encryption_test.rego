package policies.ebs.ebs_01_encryption_test

import data.policies.ebs.ebs_01_encryption

test_ebs_encrypted if {
  test_input := {"volume_id": "vol-0123456789abcdef0", "encrypted": true}
  count(policies.ebs.ebs_01_encryption.deny) == 0 with input as test_input
}

test_ebs_not_encrypted if {
  test_input := {"volume_id": "vol-0fedcba9876543210", "encrypted": false}
  count(policies.ebs.ebs_01_encryption.deny) > 0 with input as test_input
}
