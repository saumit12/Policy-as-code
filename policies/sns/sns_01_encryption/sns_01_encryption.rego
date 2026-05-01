package policies.sns.sns_01_encryption

default deny = false

deny[msg] {
  not input.encryption_enabled
  msg = sprintf("SNS topic '%s' is not encrypted", [input.name])
}
