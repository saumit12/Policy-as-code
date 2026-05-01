package policies.rds.rds_01_encryption_test

import data.policies.rds.rds_01_encryption

test_rds_encrypted {
  input := {"name": "customer-db", "storage_encrypted": true}
  not policies.rds.rds_01_encryption.deny with input as input
}

test_rds_not_encrypted {
  input := {"name": "dev-db", "storage_encrypted": false}
  policies.rds.rds_01_encryption.deny with input as input
}
