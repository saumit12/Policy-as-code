package policies.elasticache.elasticache_01_encryption_test

import data.policies.elasticache.elasticache_01_encryption

test_elasticache_encrypted {
  input := {"name": "cache-cluster", "at_rest_encryption_enabled": true}
  not policies.elasticache.elasticache_01_encryption.deny with input as input
}

test_elasticache_not_encrypted {
  input := {"name": "public-cache", "at_rest_encryption_enabled": false}
  policies.elasticache.elasticache_01_encryption.deny with input as input
}
