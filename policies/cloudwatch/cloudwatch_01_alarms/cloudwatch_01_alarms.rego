package policies.cloudwatch.cloudwatch_01_alarms

deny contains msg if {
  not input.alarms_enabled
  msg := sprintf("CloudWatch alarms are not enabled for '%s'", [input.resource])
}
