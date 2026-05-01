package policies.vpc.vpc_01_flow_logs_test

import data.policies.vpc.vpc_01_flow_logs

test_vpc_with_flow_logs {
  input := {"name": "app-vpc", "flow_logs_enabled": true}
  not policies.vpc.vpc_01_flow_logs.deny with input as input
}

test_vpc_without_flow_logs {
  input := {"name": "open-vpc", "flow_logs_enabled": false}
  policies.vpc.vpc_01_flow_logs.deny with input as input
}
