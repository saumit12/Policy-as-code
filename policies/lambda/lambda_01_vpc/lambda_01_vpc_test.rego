package policies.lambda.lambda_01_vpc_test

import data.policies.lambda.lambda_01_vpc

test_lambda_in_vpc {
  input := {"name": "process-event", "vpc_configured": true}
  not policies.lambda.lambda_01_vpc.deny with input as input
}

test_lambda_not_in_vpc {
  input := {"name": "public-invoker", "vpc_configured": false}
  policies.lambda.lambda_01_vpc.deny with input as input
}
