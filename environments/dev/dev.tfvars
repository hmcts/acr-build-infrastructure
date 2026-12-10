zr_subscription_id     = "1c4f0704-a29e-403d-b719-b90c34ef14c9"
zr_resource_group_name = "rpe-acr-nonprod-rg"
create_resource_group  = true

zr_acr = {
  hmctsnonprod = {
    sku                           = "Premium"
    admin_enabled                 = false
    anonymous_pull_enabled        = false
    public_network_access_enabled = true
    role_assignment_mode          = "AbacRepositoryPermissions"
  }
}

cache_rule_dockerhub_credentials = {
  key_vault_name       = "cftsbox-intsvc"
  key_vault_rg         = "core-infra-intsvc-rg"
  username_secret_name = "docker-hub-acr-cache-user"
  password_secret_name = "docker-hub-acr-cache-token"
}
