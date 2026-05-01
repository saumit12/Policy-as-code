package policies.elasticache.elasticache_01_encryption_test

import data.policies.elasticache.elasticache_01_encryption

test_elasticache_encrypted if {
  test_input := {"name": "cache-cluster", "at_rest_encryption_enabled": true}
  count(policies.elasticache.elasticache_01_encryption.deny) == 0 with input as test_input
}

test_elasticache_not_encrypted if {
  test_input := {"name": "public-cache", "at_rest_encryption_enabled": false}
  count(policies.elasticache.elasticache_01_encryption.deny) > 0 with input as test_input
}
