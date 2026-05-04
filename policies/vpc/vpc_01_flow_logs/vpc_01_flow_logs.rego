package policies.vpc.vpc_01_flow_logs

deny contains msg if {
  not input.flow_logs_enabled
  msg := sprintf("VPC '%s' does not have flow logs enabled", [input.name])
}
