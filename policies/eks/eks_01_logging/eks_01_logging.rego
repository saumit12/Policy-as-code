package policies.eks.eks_01_logging

deny contains msg if {
  not input.control_plane_logging_enabled
  msg := sprintf("EKS cluster '%s' does not have control plane logging enabled", [input.name])
}
