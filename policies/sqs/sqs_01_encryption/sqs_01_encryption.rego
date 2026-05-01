package policies.sqs.sqs_01_encryption

default deny = false

deny contains msg if {
  not input.encryption_enabled
  msg := sprintf("SQS queue '%s' is not encrypted", [input.name])
}
