package policies.rds.rds_01_encryption_test

import data.policies.rds.rds_01_encryption

test_rds_encrypted if {
  test_input := {"name": "customer-db", "storage_encrypted": true}
  count(policies.rds.rds_01_encryption.deny) == 0 with input as test_input
}

test_rds_not_encrypted if {
  test_input := {"name": "dev-db", "storage_encrypted": false}
  count(policies.rds.rds_01_encryption.deny) > 0 with input as test_input
}
