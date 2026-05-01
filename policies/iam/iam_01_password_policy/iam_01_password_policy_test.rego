package policies.iam.iam_01_password_policy_test

import data.policies.iam.iam_01_password_policy

test_password_policy_enabled {
  input := {"password_policy_enabled": true}
  not policies.iam.iam_01_password_policy.deny with input as input
}

test_password_policy_disabled {
  input := {"password_policy_enabled": false}
  policies.iam.iam_01_password_policy.deny with input as input
}
