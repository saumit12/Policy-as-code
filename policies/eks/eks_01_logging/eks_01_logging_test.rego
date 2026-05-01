package policies.eks.eks_01_logging_test

import data.policies.eks.eks_01_logging

test_eks_logging_enabled {
  input := {"name": "prod-cluster", "control_plane_logging_enabled": true}
  count(policies.eks.eks_01_logging.deny) == 0 with input as input
}

test_eks_logging_disabled {
  input := {"name": "dev-cluster", "control_plane_logging_enabled": false}
  count(policies.eks.eks_01_logging.deny) > 0 with input as input
}
