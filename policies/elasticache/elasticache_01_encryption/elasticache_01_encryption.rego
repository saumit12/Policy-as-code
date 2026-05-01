package policies.elasticache.elasticache_01_encryption

default deny = false

deny[msg] {
  not input.at_rest_encryption_enabled
  msg = sprintf("ElastiCache cluster '%s' is not encrypted at rest", [input.name])
}
