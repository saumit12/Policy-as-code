package policies.s3.s3_01_iam

deny contains msg if {
  not input.iam_role_attached
  msg := sprintf("S3 bucket '%s' does not have IAM role association", [input.name])
}
