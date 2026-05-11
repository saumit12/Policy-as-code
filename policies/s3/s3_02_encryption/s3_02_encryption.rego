package policies.s3.s3_02_encryption

deny[msg] {
  not input.encrypted
  msg := sprintf("S3 bucket '%s' is not encrypted", [input.name])
}
