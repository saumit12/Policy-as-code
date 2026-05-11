package policies.kms.kms_01_key_rotation

deny[msg] {
  not input.key_rotation_enabled
  msg := sprintf("KMS key '%s' does not have automatic rotation enabled", [input.name])
}
