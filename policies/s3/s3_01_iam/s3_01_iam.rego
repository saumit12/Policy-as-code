package policies.s3.s3_01_iam

import data.lib.common

default deny = false

deny contains msg if {
  not common.resource_has_iam_role(input)
  msg := sprintf("S3 bucket '%s' does not have IAM role association", [input.name])
}
