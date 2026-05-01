package lib.common

resource_has_iam_role(resource) {
  resource.iam_role_attached == true
}

resource_is_encrypted(resource) {
  resource.encrypted == true
}
