package policies.vpc.vpc_01_flow_logs_test

import data.policies.vpc.vpc_01_flow_logs

test_vpc_with_flow_logs if {
  test_input := {"name": "app-vpc", "flow_logs_enabled": true}
  count(policies.vpc.vpc_01_flow_logs.deny) == 0 with input as test_input
}

test_vpc_without_flow_logs if {
  test_input := {"name": "open-vpc", "flow_logs_enabled": false}
  count(policies.vpc.vpc_01_flow_logs.deny) > 0 with input as test_input
}
