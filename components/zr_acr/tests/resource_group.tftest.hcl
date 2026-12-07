mock_provider "azurerm" {}
mock_provider "azurerm" {
  alias = "keyvault"

  mock_data "azurerm_key_vault" {
    defaults = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-vault-rg/providers/Microsoft.KeyVault/vaults/test-vault"
    }
  }

  mock_data "azurerm_key_vault_secret" {
    defaults = {
      versionless_id = "https://test-vault.vault.azure.net/secrets/test"
    }
  }
}
mock_provider "azuread" {}

variables {
  env                    = "prod"
  product                = "cft-platform"
  builtFrom              = "test"
  zr_resource_group_name = "test-acr-rg"
  zr_subscription_id     = "8999dec3-0104-4a27-94ee-6588559729d1"
  location               = "uksouth"
  cache_rule_dockerhub_credentials = {
    key_vault_name       = "test-vault"
    key_vault_rg         = "test-vault-rg"
    username_secret_name = "username"
    password_secret_name = "password"
  }
  zr_acr = {
    testregistry = {
      sku                     = "Premium"
      admin_enabled           = false
      enable_managed_identity = true
    }
  }
}

run "lookup_existing" {
  command = plan

  providers = {
    azurerm          = azurerm
    azurerm.keyvault = azurerm.keyvault
    azuread          = azuread
  }

  override_data {
    target = data.azurerm_resource_group.zr_acr_resource_group[0]
    values = {
      name     = "test-acr-rg"
      location = "ukwest"
    }
  }

  assert {
    condition     = length(azurerm_resource_group.zr_acr_resource_group) == 0
    error_message = "The default must not create a resource group."
  }

  assert {
    condition     = azurerm_container_registry.container_registry["testregistry"].location == "ukwest" && azurerm_user_assigned_identity.acr_identity["testregistry"].location == "ukwest"
    error_message = "Registry and identity must use the existing resource group's location."
  }

  assert {
    condition     = azurerm_container_registry.container_registry["testregistry"].zone_redundancy_enabled
    error_message = "Existing registries must retain zone redundancy."
  }

  assert {
    condition     = azurerm_container_registry.container_registry["testregistry"].role_assignment_mode == "LegacyRegistryPermissions"
    error_message = "Existing registries must retain the legacy permissions mode by default."
  }
}

run "create_group" {
  command = plan

  providers = {
    azurerm          = azurerm
    azurerm.keyvault = azurerm.keyvault
    azuread          = azuread
  }

  variables {
    create_resource_group = true
  }

  assert {
    condition     = length(azurerm_resource_group.zr_acr_resource_group) == 1 && length(data.azurerm_resource_group.zr_acr_resource_group) == 0
    error_message = "Creation must not perform an existing resource group lookup."
  }

  assert {
    condition     = azurerm_container_registry.container_registry["testregistry"].resource_group_name == "test-acr-rg" && azurerm_container_registry.container_registry["testregistry"].location == "uksouth" && azurerm_user_assigned_identity.acr_identity["testregistry"].location == "uksouth"
    error_message = "Registry and identity must use the created resource group."
  }
}

run "dev_subscription" {
  command = plan

  providers = {
    azurerm          = azurerm
    azurerm.keyvault = azurerm.keyvault
    azuread          = azuread
  }

  variables {
    env                   = "dev"
    create_resource_group = true
  }

  assert {
    condition     = local.subscription_mapping[var.env] == "1c4f0704-a29e-403d-b719-b90c34ef14c9"
    error_message = "The dev environment must target the DCD-CNP-DEV subscription."
  }

  assert {
    condition     = local.keyvault_subscription_mapping[var.env] == local.keyvault_subscription_mapping["sbox"]
    error_message = "Dev must use the sandbox Key Vault subscription."
  }
}
