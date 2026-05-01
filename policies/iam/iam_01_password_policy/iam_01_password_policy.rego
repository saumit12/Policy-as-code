package policies.iam.iam_01_password_policy

default deny = false

deny contains msg if {
  not input.password_policy_enabled
  msg := sprintf("IAM account password policy is not enabled", [])
}
