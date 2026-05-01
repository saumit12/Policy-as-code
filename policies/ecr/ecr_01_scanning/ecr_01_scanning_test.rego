package policies.ecr.ecr_01_scanning_test

import data.policies.ecr.ecr_01_scanning

test_ecr_scanning_enabled {
  input := {"name": "app-images", "image_scanning_enabled": true}
  not policies.ecr.ecr_01_scanning.deny with input as input
}

test_ecr_scanning_disabled {
  input := {"name": "legacy-images", "image_scanning_enabled": false}
  policies.ecr.ecr_01_scanning.deny with input as input
}
