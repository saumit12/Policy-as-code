package policies.s3.s3_02_encryption_test

import data.policies.s3.s3_02_encryption

test_bucket_encrypted if {
  test_input := {"name": "encrypted-bucket", "encrypted": true}
  count(policies.s3.s3_02_encryption.deny) == 0 with input as test_input
}

test_bucket_not_encrypted if {
  test_input := {"name": "unencrypted-bucket", "encrypted": false}
  count(policies.s3.s3_02_encryption.deny) > 0 with input as test_input
}
