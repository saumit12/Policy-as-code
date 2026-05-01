package policies.iam.iam_01_password_policy_test

import data.policies.iam.iam_01_password_policy

test_password_policy_enabled if {
  input := {"password_policy_enabled": true}
  count(policies.iam.iam_01_password_policy.deny) == 0 with input as input
}

test_password_policy_disabled if {
  input := {"password_policy_enabled": false}
  count(policies.iam.iam_01_password_policy.deny) > 0 with input as input
}
