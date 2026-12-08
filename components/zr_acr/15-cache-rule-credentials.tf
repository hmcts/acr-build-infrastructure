
locals {
  dockerhub_registries = var.cache_rule_dockerhub_credentials == null ? {} : var.zr_acr
}

# Lookup the Key Vault by name
data "azurerm_key_vault" "dockerhub" {
  count               = var.cache_rule_dockerhub_credentials == null ? 0 : 1
  provider            = azurerm.keyvault
  name                = var.cache_rule_dockerhub_credentials["key_vault_name"]
  resource_group_name = var.cache_rule_dockerhub_credentials["key_vault_rg"]
}

# Lookup the username secret
data "azurerm_key_vault_secret" "dockerhub_username" {
  count        = length(data.azurerm_key_vault.dockerhub)
  provider     = azurerm.keyvault
  name         = var.cache_rule_dockerhub_credentials["username_secret_name"]
  key_vault_id = data.azurerm_key_vault.dockerhub[count.index].id
}

# Lookup the password secret
data "azurerm_key_vault_secret" "dockerhub_password" {
  count        = length(data.azurerm_key_vault.dockerhub)
  provider     = azurerm.keyvault
  name         = var.cache_rule_dockerhub_credentials["password_secret_name"]
  key_vault_id = data.azurerm_key_vault.dockerhub[count.index].id
}

resource "azurerm_container_registry_credential_set" "dockerhub" {
  for_each = local.dockerhub_registries

  name                  = "dockerhub"
  container_registry_id = azurerm_container_registry.container_registry[each.key].id
  login_server          = "docker.io"

  identity {
    type = "SystemAssigned"
  }

  authentication_credentials {
    username_secret_id = data.azurerm_key_vault_secret.dockerhub_username[0].versionless_id
    password_secret_id = data.azurerm_key_vault_secret.dockerhub_password[0].versionless_id
  }
}

resource "azurerm_key_vault_access_policy" "acr_credential_read_secrets" {
  for_each = local.dockerhub_registries
  provider = azurerm.keyvault

  key_vault_id       = data.azurerm_key_vault.dockerhub[0].id
  tenant_id          = azurerm_container_registry_credential_set.dockerhub[each.key].identity[0].tenant_id
  object_id          = azurerm_container_registry_credential_set.dockerhub[each.key].identity[0].principal_id
  secret_permissions = ["Get", "List"]
}
