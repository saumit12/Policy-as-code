package policies.cloudwatch.cloudwatch_01_alarms_test

import data.policies.cloudwatch.cloudwatch_01_alarms

test_cloudwatch_alarms_enabled {
  input := {"resource": "ec2-instance", "alarms_enabled": true}
  not policies.cloudwatch.cloudwatch_01_alarms.deny with input as input
}

test_cloudwatch_alarms_disabled {
  input := {"resource": "ec2-instance", "alarms_enabled": false}
  policies.cloudwatch.cloudwatch_01_alarms.deny with input as input
}
