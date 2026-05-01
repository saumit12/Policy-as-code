package policies.ecr.ecr_01_scanning_test

import data.policies.ecr.ecr_01_scanning

test_ecr_scanning_enabled if {
  input := {"name": "app-images", "image_scanning_enabled": true}
  count(policies.ecr.ecr_01_scanning.deny) == 0 with input as input
}

test_ecr_scanning_disabled if {
  input := {"name": "legacy-images", "image_scanning_enabled": false}
  count(policies.ecr.ecr_01_scanning.deny) > 0 with input as input
}
