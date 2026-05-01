package policies.cloudwatch.cloudwatch_01_alarms

default deny = false

deny[msg] {
  not input.alarms_enabled
  msg = sprintf("CloudWatch alarms are not enabled for '%s'", [input.resource])
}
