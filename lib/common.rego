package lib.common

resource_has_iam_role(resource) if {
  resource.iam_role_attached == true
}

resource_is_encrypted(resource) if {
  resource.encrypted == true
}
