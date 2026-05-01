package policies.lambda.lambda_01_vpc

default deny = false

deny contains msg if {
  not input.vpc_configured
  msg := sprintf("Lambda function '%s' is not configured in a VPC", [input.name])
}
