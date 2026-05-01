package policies.rds.rds_01_encryption

default deny = false

deny[msg] {
  not input.storage_encrypted
  msg = sprintf("RDS instance '%s' is not encrypted at rest", [input.name])
}
