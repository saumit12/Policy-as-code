package policies.cloudtrail.cloudtrail_01_enabled

deny[msg] {
  not input.cloudtrail_enabled
  msg := sprintf("CloudTrail is not enabled for region '%s'", [input.region])
}
