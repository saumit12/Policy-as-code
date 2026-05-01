package policies.efs.efs_01_encryption

default deny = false

deny contains msg if {
  not input.encrypted
  msg := sprintf("EFS file system '%s' is not encrypted", [input.name])
}
