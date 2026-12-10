data "azurerm_resource_group" "zr_acr_resource_group" {
  count = var.create_resource_group ? 0 : 1
  name  = var.zr_resource_group_name
}

resource "azurerm_resource_group" "zr_acr_resource_group" {
  count    = var.create_resource_group ? 1 : 0
  name     = var.zr_resource_group_name
  location = var.location
  tags     = local.zr_acr_tags
}

locals {
  zr_resource_group_name     = var.create_resource_group ? azurerm_resource_group.zr_acr_resource_group[0].name : data.azurerm_resource_group.zr_acr_resource_group[0].name
  zr_resource_group_location = var.create_resource_group ? azurerm_resource_group.zr_acr_resource_group[0].location : data.azurerm_resource_group.zr_acr_resource_group[0].location
}

#--------------------------------------------------------------
# Zone-Redundant Azure Container Registries
#--------------------------------------------------------------

resource "azurerm_user_assigned_identity" "acr_identity" {
  for_each = { for k, v in var.zr_acr : k => v if v.enable_managed_identity }

  name                = "${each.key}-identity"
  resource_group_name = local.zr_resource_group_name
  location            = local.zr_resource_group_location
  tags                = module.tags.common_tags
}

# Optional role assignments on the managed identity itself
resource "azurerm_role_assignment" "acr_identity" {
  for_each = merge([
    for acr_name, acr_config in var.zr_acr : {
      for role_key, role_config in acr_config.identity_role_assignments :
      "${acr_name}-${role_key}" => {
        acr_name             = acr_name
        principal_id         = role_config.principal_id
        role_definition_name = role_config.role_definition_name
        principal_type       = role_config.principal_type
      } if acr_config.enable_managed_identity
    }
  ]...)

  scope                = azurerm_user_assigned_identity.acr_identity[each.value.acr_name].id
  role_definition_name = each.value.role_definition_name
  principal_id         = each.value.principal_id
  principal_type       = each.value.principal_type
}

resource "azurerm_container_registry" "container_registry" {
  for_each = var.zr_acr

  name                          = each.key
  resource_group_name           = local.zr_resource_group_name
  location                      = local.zr_resource_group_location
  admin_enabled                 = each.value.admin_enabled
  anonymous_pull_enabled        = each.value.anonymous_pull_enabled
  public_network_access_enabled = each.value.public_network_access_enabled
  sku                           = each.value.sku
  zone_redundancy_enabled       = true
  retention_policy_in_days      = 1
  role_assignment_mode          = each.value.role_assignment_mode
  tags                          = local.zr_acr_tags

  dynamic "identity" {
    for_each = each.value.enable_managed_identity ? [1] : []
    content {
      type = "UserAssigned"
      identity_ids = [
        azurerm_user_assigned_identity.acr_identity[each.key].id
      ]
    }
  }
}

# Optional role assignments for ZR ACRs
resource "azurerm_role_assignment" "zr_acr" {
  for_each = merge([
    for acr_name, acr_config in var.zr_acr : {
      for role_key, role_config in acr_config.role_assignments :
      "${acr_name}-${role_key}" => {
        acr_name             = acr_name
        principal_id         = role_config.principal_id
        role_definition_name = role_config.role_definition_name
        principal_type       = role_config.principal_type
      }
    }
  ]...)

  scope                = azurerm_container_registry.container_registry[each.value.acr_name].id
  role_definition_name = each.value.role_definition_name
  principal_id         = each.value.principal_id
  principal_type       = each.value.principal_type
}

# azurerm_role_assignment is one principal to one role, so each principal's role list
# is flattened into one entry per principal and role. distinct() drops repeated roles.
locals {
  abac_role_assignments = merge([
    for acr_name, acr_config in var.zr_acr : {
      for item in flatten([
        for principal_key, principal in acr_config.abac_role_assignments : [
          for role in distinct(principal.roles) : {
            key            = "${acr_name}-${principal_key}-${role}"
            acr_name       = acr_name
            principal_id   = principal.principal_id
            principal_type = principal.principal_type
            role           = role
          }
        ]
      ]) : item.key => item
    }
  ]...)
}

# Role assignments for ABAC-mode ACRs, created without conditions so access is registry-wide
resource "azurerm_role_assignment" "zr_acr_abac" {
  for_each = local.abac_role_assignments

  scope                = azurerm_container_registry.container_registry[each.value.acr_name].id
  role_definition_name = each.value.role
  principal_id         = each.value.principal_id
  principal_type       = each.value.principal_type
}
