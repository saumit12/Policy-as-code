package policies.cloudtrail.cloudtrail_01_enabled_test

import data.policies.cloudtrail.cloudtrail_01_enabled

test_cloudtrail_enabled {
  input := {"region": "us-east-1", "cloudtrail_enabled": true}
  not policies.cloudtrail.cloudtrail_01_enabled.deny with input as input
}

test_cloudtrail_disabled {
  input := {"region": "us-east-1", "cloudtrail_enabled": false}
  policies.cloudtrail.cloudtrail_01_enabled.deny with input as input
}
