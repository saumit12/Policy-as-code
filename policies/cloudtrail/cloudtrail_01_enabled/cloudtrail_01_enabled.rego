package policies.cloudtrail.cloudtrail_01_enabled

default deny = false

deny contains msg if {
  not input.cloudtrail_enabled
  msg := sprintf("CloudTrail is not enabled for region '%s'", [input.region])
}
