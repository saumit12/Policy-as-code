package policies.efs.efs_01_encryption_test

import data.policies.efs.efs_01_encryption as efs_01_encryption

test_efs_encrypted {
  test_input := {"name": "data-store", "encrypted": true}
  count(efs_01_encryption.deny) == 0 with input as test_input
}

test_efs_not_encrypted {
  test_input := {"name": "public-share", "encrypted": false}
  count(efs_01_encryption.deny) > 0 with input as test_input
}
