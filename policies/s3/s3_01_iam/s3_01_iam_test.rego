package policies.s3.s3_01_iam_test

import data.policies.s3.s3_01_iam

test_bucket_with_iam_role if {
  test_input := {"name": "prod-bucket", "iam_role_attached": true}
  count(policies.s3.s3_01_iam.deny) == 0 with input as test_input
}

test_bucket_without_iam_role if {
  test_input := {"name": "dev-bucket", "iam_role_attached": false}
  count(policies.s3.s3_01_iam.deny) > 0 with input as test_input
}
