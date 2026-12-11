mock_provider "azurerm" {}
mock_provider "azurerm" {
  alias           = "keyvault"
  override_during = plan

  mock_data "azurerm_key_vault" {
    defaults = {
      id        = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-vault-rg/providers/Microsoft.KeyVault/vaults/test-vault"
      vault_uri = "https://test-vault.vault.azure.net/"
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

  assert {
    condition     = !azurerm_container_registry.container_registry["testregistry"].public_network_access_enabled
    error_message = "Public network access must be disabled unless explicitly enabled."
  }

  assert {
    condition     = local.subscription_mapping[var.env] == "8999dec3-0104-4a27-94ee-6588559729d1" && local.keyvault_subscription_id == "1baf5470-1c3e-40d3-a6f7-74bfbce4b348"
    error_message = "Production must still target the existing registry and Key Vault subscriptions."
  }

  assert {
    condition     = toset(keys(azurerm_container_registry_credential_set.dockerhub)) == toset(keys(var.zr_acr)) && toset(keys(azurerm_key_vault_access_policy.acr_credential_read_secrets)) == toset(keys(var.zr_acr))
    error_message = "Production must retain the existing Docker Hub credential and vault policy instance keys."
  }

  assert {
    condition = alltrue([
      azurerm_container_registry_credential_set.dockerhub["testregistry"].authentication_credentials[0].username_secret_id == "https://test-vault.vault.azure.net/secrets/username",
      azurerm_container_registry_credential_set.dockerhub["testregistry"].authentication_credentials[0].password_secret_id == "https://test-vault.vault.azure.net/secrets/password",
    ])
    error_message = "Production must configure both versionless Docker Hub secret references."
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

run "sandbox_cache" {
  command = plan

  providers = {
    azurerm          = azurerm
    azurerm.keyvault = azurerm.keyvault
    azuread          = azuread
  }

  variables {
    env                = "sbox"
    zr_subscription_id = "bf308a5c-0624-4334-8ff8-8dca9fd43783"
  }

  override_data {
    target = data.azurerm_key_vault.dockerhub[0]
    values = {
      id        = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-vault-rg/providers/Microsoft.KeyVault/vaults/test-vault"
      vault_uri = "https://test-vault.vault.azure.net"
    }
  }

  assert {
    condition     = local.subscription_mapping[var.env] == "bf308a5c-0624-4334-8ff8-8dca9fd43783" && local.keyvault_subscription_id == "1497c3d7-ab6d-4bb7-8a10-b51d03189ee3"
    error_message = "Sandbox must still target the existing registry and Key Vault subscriptions."
  }

  assert {
    condition     = toset(keys(azurerm_container_registry_credential_set.dockerhub)) == toset(keys(var.zr_acr)) && toset(keys(azurerm_key_vault_access_policy.acr_credential_read_secrets)) == toset(keys(var.zr_acr))
    error_message = "Sandbox must retain the existing Docker Hub credential and vault policy instance keys."
  }

  assert {
    condition = alltrue([
      azurerm_container_registry_credential_set.dockerhub["testregistry"].authentication_credentials[0].username_secret_id == "https://test-vault.vault.azure.net/secrets/username",
      azurerm_container_registry_credential_set.dockerhub["testregistry"].authentication_credentials[0].password_secret_id == "https://test-vault.vault.azure.net/secrets/password",
    ])
    error_message = "Sandbox must configure both versionless Docker Hub secret references."
  }
}

run "dev_abac_with_vault_references" {
  command = plan

  providers = {
    azurerm          = azurerm
    azurerm.keyvault = azurerm.keyvault
    azuread          = azuread
  }

  variables {
    env                    = "dev"
    zr_resource_group_name = "rpe-acr-nonprod-rg"
    zr_subscription_id     = "1c4f0704-a29e-403d-b719-b90c34ef14c9"
    create_resource_group  = true
    cache_rule_dockerhub_credentials = {
      key_vault_name       = "cftsbox-intsvc"
      key_vault_rg         = "core-infra-intsvc-rg"
      username_secret_name = "mock-username"
      password_secret_name = "mock-password"
    }
    zr_acr = {
      hmctsnonprod = {
        sku                           = "Premium"
        admin_enabled                 = false
        public_network_access_enabled = true
        role_assignment_mode          = "AbacRepositoryPermissions"
      }
    }
  }

  override_data {
    target = data.azurerm_key_vault.dockerhub[0]
    values = {
      id        = "/subscriptions/1497c3d7-ab6d-4bb7-8a10-b51d03189ee3/resourceGroups/core-infra-intsvc-rg/providers/Microsoft.KeyVault/vaults/cftsbox-intsvc"
      vault_uri = "https://cftsbox-intsvc.vault.azure.net/"
    }
  }

  override_resource {
    target          = azurerm_container_registry_credential_set.dockerhub["hmctsnonprod"]
    override_during = plan
    values = {
      identity = {
        principal_id = "10000000-0000-4000-8000-000000000001"
        tenant_id    = "20000000-0000-4000-8000-000000000002"
      }
    }
  }

  assert {
    condition     = local.subscription_mapping[var.env] == "1c4f0704-a29e-403d-b719-b90c34ef14c9"
    error_message = "The dev environment must target the DCD-CNP-DEV subscription."
  }

  assert {
    condition = alltrue([
      local.keyvault_subscription_id == "1497c3d7-ab6d-4bb7-8a10-b51d03189ee3",
      data.azurerm_key_vault.dockerhub[0].name == "cftsbox-intsvc",
      data.azurerm_key_vault.dockerhub[0].resource_group_name == "core-infra-intsvc-rg",
    ])
    error_message = "Dev must use the existing PTL Sandbox vault for Docker Hub credentials."
  }

  assert {
    condition = alltrue([
      azurerm_container_registry_credential_set.dockerhub["hmctsnonprod"].authentication_credentials[0].username_secret_id == "https://cftsbox-intsvc.vault.azure.net/secrets/mock-username",
      azurerm_container_registry_credential_set.dockerhub["hmctsnonprod"].authentication_credentials[0].password_secret_id == "https://cftsbox-intsvc.vault.azure.net/secrets/mock-password",
    ])
    error_message = "Dev must configure versionless Docker Hub secret references without reading secret values."
  }

  assert {
    condition = alltrue([
      length(azurerm_key_vault_access_policy.acr_credential_read_secrets) == 1,
      azurerm_key_vault_access_policy.acr_credential_read_secrets["hmctsnonprod"].key_vault_id == data.azurerm_key_vault.dockerhub[0].id,
      azurerm_key_vault_access_policy.acr_credential_read_secrets["hmctsnonprod"].object_id == "10000000-0000-4000-8000-000000000001",
      azurerm_key_vault_access_policy.acr_credential_read_secrets["hmctsnonprod"].tenant_id == "20000000-0000-4000-8000-000000000002",
      toset(azurerm_key_vault_access_policy.acr_credential_read_secrets["hmctsnonprod"].secret_permissions) == toset(["Get", "List"]),
    ])
    error_message = "Dev must grant secret Get/List on the selected vault to the Docker Hub credential set's own identity."
  }

  assert {
    condition = alltrue([
      length(azurerm_role_assignment.zr_acr) == 0,
      length(azurerm_role_assignment.acr_identity) == 0,
    ])
    error_message = "The vault policy must not add any ACR role assignments."
  }

  assert {
    condition = alltrue([
      azurerm_container_registry.container_registry["hmctsnonprod"].role_assignment_mode == "AbacRepositoryPermissions",
      !azurerm_container_registry.container_registry["hmctsnonprod"].admin_enabled,
      !azurerm_container_registry.container_registry["hmctsnonprod"].anonymous_pull_enabled,
      azurerm_container_registry.container_registry["hmctsnonprod"].public_network_access_enabled,
      azurerm_container_registry.container_registry["hmctsnonprod"].zone_redundancy_enabled,
      azurerm_container_registry.container_registry["hmctsnonprod"].retention_policy_in_days == 1,
    ])
    error_message = "Dev must match the reviewed production settings while enabling ABAC and disabling admin and anonymous pull."
  }

  assert {
    condition = alltrue([
      azurerm_container_registry.container_registry["hmctsnonprod"].tags["environment"] == "development",
      azurerm_container_registry.container_registry["hmctsnonprod"].tags["criticality"] == "Medium",
      azurerm_resource_group.zr_acr_resource_group[0].tags["environment"] == "development",
      azurerm_resource_group.zr_acr_resource_group[0].tags["criticality"] == "Medium",
    ])
    error_message = "Both the dev registry and its managed resource group must be tagged dev / Medium."
  }
}

run "role_assignments_flattened_to_one_assignment_per_role" {
  command = plan

  providers = {
    azurerm          = azurerm
    azurerm.keyvault = azurerm.keyvault
    azuread          = azuread
  }

  variables {
    env                    = "dev"
    zr_resource_group_name = "rpe-acr-nonprod-rg"
    zr_subscription_id     = "1c4f0704-a29e-403d-b719-b90c34ef14c9"
    create_resource_group  = true
    cache_rule_dockerhub_credentials = {
      key_vault_name       = "cftsbox-intsvc"
      key_vault_rg         = "core-infra-intsvc-rg"
      username_secret_name = "mock-username"
      password_secret_name = "mock-password"
    }
    zr_acr = {
      hmctsnonprod = {
        sku                  = "Premium"
        admin_enabled        = false
        role_assignment_mode = "AbacRepositoryPermissions"
        role_assignments = {
          "jenkins-mi" = {
            principal_id = "30000000-0000-4000-8000-000000000003"
            roles = [
              "Container Registry Repository Writer",
              "Container Registry Repository Catalog Lister",
              "Container Registry Repository Catalog Lister",
            ]
          }
          "developers" = {
            principal_id   = "40000000-0000-4000-8000-000000000004"
            principal_type = "Group"
            roles          = ["Container Registry Repository Reader"]
          }
        }
      }
    }
  }

  override_data {
    target = data.azurerm_key_vault.dockerhub[0]
    values = {
      id        = "/subscriptions/1497c3d7-ab6d-4bb7-8a10-b51d03189ee3/resourceGroups/core-infra-intsvc-rg/providers/Microsoft.KeyVault/vaults/cftsbox-intsvc"
      vault_uri = "https://cftsbox-intsvc.vault.azure.net/"
    }
  }

  override_resource {
    target          = azurerm_container_registry_credential_set.dockerhub["hmctsnonprod"]
    override_during = plan
    values = {
      identity = {
        principal_id = "10000000-0000-4000-8000-000000000001"
        tenant_id    = "20000000-0000-4000-8000-000000000002"
      }
    }
  }

  assert {
    condition = toset(keys(azurerm_role_assignment.zr_acr)) == toset([
      "hmctsnonprod-jenkins-mi-container-registry-repository-writer",
      "hmctsnonprod-jenkins-mi-container-registry-repository-catalog-lister",
      "hmctsnonprod-developers-container-registry-repository-reader",
    ])
    error_message = "Each principal's role list must become one assignment per distinct role, with lowercase hyphenated keys."
  }

  assert {
    condition = alltrue([
      azurerm_role_assignment.zr_acr["hmctsnonprod-developers-container-registry-repository-reader"].principal_type == "Group",
      azurerm_role_assignment.zr_acr["hmctsnonprod-developers-container-registry-repository-reader"].role_definition_name == "Container Registry Repository Reader",
      azurerm_role_assignment.zr_acr["hmctsnonprod-jenkins-mi-container-registry-repository-writer"].principal_type == "ServicePrincipal",
      azurerm_role_assignment.zr_acr["hmctsnonprod-jenkins-mi-container-registry-repository-writer"].role_definition_name == "Container Registry Repository Writer",
    ])
    error_message = "The role name and principal type must carry through to each flattened assignment."
  }
}

run "legacy_principal_with_multiple_roles" {
  command = plan

  providers = {
    azurerm          = azurerm
    azurerm.keyvault = azurerm.keyvault
    azuread          = azuread
  }

  variables {
    zr_acr = {
      testregistry = {
        sku           = "Premium"
        admin_enabled = false
        role_assignments = {
          "jenkins-mi" = {
            principal_id = "30000000-0000-4000-8000-000000000003"
            roles        = ["AcrPull", "Contributor"]
          }
        }
      }
    }
  }

  assert {
    condition = toset(keys(azurerm_role_assignment.zr_acr)) == toset([
      "testregistry-jenkins-mi-acrpull",
      "testregistry-jenkins-mi-contributor",
    ])
    error_message = "A principal with several legacy roles must get one assignment per role, keyed by registry, principal and role."
  }
}

run "dev_requires_cache_credentials" {
  command = plan

  providers = {
    azurerm          = azurerm
    azurerm.keyvault = azurerm.keyvault
    azuread          = azuread
  }

  variables {
    env                              = "dev"
    zr_subscription_id               = "1c4f0704-a29e-403d-b719-b90c34ef14c9"
    cache_rule_dockerhub_credentials = null
  }

  expect_failures = [var.cache_rule_dockerhub_credentials]
}
