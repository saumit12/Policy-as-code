package policies.sns.sns_01_encryption

default deny = false

deny contains msg if {
  not input.encryption_enabled
  msg := sprintf("SNS topic '%s' is not encrypted", [input.name])
}
