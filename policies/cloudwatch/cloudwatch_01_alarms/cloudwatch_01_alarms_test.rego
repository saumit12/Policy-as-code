package policies.cloudwatch.cloudwatch_01_alarms_test

import data.policies.cloudwatch.cloudwatch_01_alarms

test_cloudwatch_alarms_enabled if {
  test_input := {"resource": "ec2-instance", "alarms_enabled": true}
  count(policies.cloudwatch.cloudwatch_01_alarms.deny) == 0 with input as test_input
}

test_cloudwatch_alarms_disabled if {
  test_input := {"resource": "ec2-instance", "alarms_enabled": false}
  count(policies.cloudwatch.cloudwatch_01_alarms.deny) > 0 with input as test_input
}
