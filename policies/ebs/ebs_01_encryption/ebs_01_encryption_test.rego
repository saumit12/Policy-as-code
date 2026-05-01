package policies.ebs.ebs_01_encryption_test

import data.policies.ebs.ebs_01_encryption

test_ebs_encrypted {
  input := {"volume_id": "vol-0123456789abcdef0", "encrypted": true}
  not policies.ebs.ebs_01_encryption.deny with input as input
}

test_ebs_not_encrypted {
  input := {"volume_id": "vol-0fedcba9876543210", "encrypted": false}
  policies.ebs.ebs_01_encryption.deny with input as input
}
