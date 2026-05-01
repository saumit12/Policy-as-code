package policies.s3.s3_02_encryption

import data.lib.common

default deny = false

deny contains msg if {
  not common.resource_is_encrypted(input)
  msg := sprintf("S3 bucket '%s' is not encrypted", [input.name])
}
