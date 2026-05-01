package policies.lambda.lambda_01_vpc_test

import data.policies.lambda.lambda_01_vpc

test_lambda_in_vpc if {
  test_input := {"name": "process-event", "vpc_configured": true}
  count(policies.lambda.lambda_01_vpc.deny) == 0 with input as test_input
}

test_lambda_not_in_vpc if {
  test_input := {"name": "public-invoker", "vpc_configured": false}
  count(policies.lambda.lambda_01_vpc.deny) > 0 with input as test_input
}
