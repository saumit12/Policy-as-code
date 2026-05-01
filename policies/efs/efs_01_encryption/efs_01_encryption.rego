package policies.efs.efs_01_encryption

default deny = false

deny[msg] {
  not input.encrypted
  msg = sprintf("EFS filesystem '%s' is not encrypted", [input.file_system_id])
}
