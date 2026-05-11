package policies.ecr.ecr_01_scanning

deny[msg] {
  not input.image_scanning_enabled
  msg := sprintf("ECR repository '%s' does not have image scanning enabled", [input.name])
}
