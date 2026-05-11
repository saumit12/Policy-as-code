package policies.ebs.ebs_01_encryption

deny[msg] {
  not input.encrypted
  msg := sprintf("EBS volume '%s' is not encrypted", [input.volume_id])
}
