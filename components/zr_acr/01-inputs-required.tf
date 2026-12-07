# General
variable "env" {}

variable "product" {}

variable "builtFrom" {}

variable "location" {
  default = "uksouth"
}

variable "expiresAfter" {
  default = "3000-01-01"
}

variable "zr_resource_group_name" {
  description = "Name of the resource group for zone-redundant ACRs"
  type        = string
}

variable "create_resource_group" {
  description = "Whether to create the resource group instead of looking up an existing one"
  type        = bool
  default     = false
}

variable "zr_subscription_id" {
  description = "Subscription ID for zone-redundant ACRs"
  type        = string
}

variable "cache_rule_dockerhub_credentials" {
  description = "Key Vault and secret names for Docker Hub credentials used by ACR Tasks with cache rules."
  type = object({
    key_vault_name       = string
    key_vault_rg         = string
    username_secret_name = string
    password_secret_name = string
  })
}

variable "zr_acr" {
  description = "Zone-redundant ACRs to be created"
  type = map(object({
    sku                     = string
    admin_enabled           = bool
    anonymous_pull_enabled  = optional(bool, false)
    enable_managed_identity = optional(bool, false)
    role_assignment_mode    = optional(string, "LegacyRegistryPermissions")
    # Role assignments on the ACR itself (e.g., AcrPull, Contributor)
    role_assignments = optional(map(object({
      principal_id         = string
      role_definition_name = string
      principal_type       = optional(string, "ServicePrincipal")
    })), {})
    # Role assignments on the managed identity resource itself
    # Used to grant permissions like "Managed Identity Operator" so other identities
    # (e.g., Jenkins) can use this identity to authenticate ACR Tasks with other registries
    identity_role_assignments = optional(map(object({
      principal_id         = string
      role_definition_name = string
      principal_type       = optional(string, "ServicePrincipal")
    })), {})
  }))
}
