package policies.cloudtrail.cloudtrail_01_enabled_test

import data.policies.cloudtrail.cloudtrail_01_enabled

test_cloudtrail_enabled if {
  input := {"region": "us-east-1", "cloudtrail_enabled": true}
  count(policies.cloudtrail.cloudtrail_01_enabled.deny) == 0 with input as input
}

test_cloudtrail_disabled if {
  input := {"region": "us-east-1", "cloudtrail_enabled": false}
  count(policies.cloudtrail.cloudtrail_01_enabled.deny) > 0 with input as input
}
