package policies.ecr.ecr_01_scanning_test

import data.policies.ecr.ecr_01_scanning

test_ecr_scanning_enabled if {
  test_input := {"name": "app-images", "image_scanning_enabled": true}
  count(policies.ecr.ecr_01_scanning.deny) == 0 with input as test_input
}

test_ecr_scanning_disabled if {
  test_input := {"name": "legacy-images", "image_scanning_enabled": false}
  count(policies.ecr.ecr_01_scanning.deny) > 0 with input as test_input
}
