package policies.sqs.sqs_01_encryption

deny[msg] {
  not input.encryption_enabled
  msg := sprintf("SQS queue '%s' is not encrypted", [input.name])
}
