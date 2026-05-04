package policies.sqs.sqs_01_encryption

deny contains msg if {
  not input.encryption_enabled
  msg := sprintf("SQS queue '%s' is not encrypted", [input.name])
}
