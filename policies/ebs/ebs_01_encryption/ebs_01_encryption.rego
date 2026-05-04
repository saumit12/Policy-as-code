package policies.ebs.ebs_01_encryption

deny contains msg if {
  not input.encrypted
  msg := sprintf("EBS volume '%s' is not encrypted", [input.volume_id])
}
