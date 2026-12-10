terraform {
  required_version = "1.11.4"

  backend "azurerm" {
    subscription_id = "04d27a32-7a07-48b3-95b8-3c8691e1a263"
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.81.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.3.0"
    }
  }
}

locals {
  subscription_mapping = {
    prod = "8999dec3-0104-4a27-94ee-6588559729d1"
    dev  = "1c4f0704-a29e-403d-b719-b90c34ef14c9"
    sbox = "bf308a5c-0624-4334-8ff8-8dca9fd43783"
  }

  keyvault_subscription_mapping = {
    prod = "1baf5470-1c3e-40d3-a6f7-74bfbce4b348"
    dev  = "1497c3d7-ab6d-4bb7-8a10-b51d03189ee3"
    sbox = "1497c3d7-ab6d-4bb7-8a10-b51d03189ee3"
  }

  keyvault_subscription_id = local.keyvault_subscription_mapping[var.env]
}

provider "azurerm" {
  features {}
  subscription_id = local.subscription_mapping[var.env]
}

provider "azuread" {}

provider "azurerm" {
  alias = "keyvault"
  features {}
  subscription_id = local.keyvault_subscription_id

  # The Dev vault grant is scoped to the vault, not subscription-level provider registration or discovery.
  resource_provider_registrations = var.env == "dev" ? "none" : null
  dynamic "enhanced_validation" {
    for_each = var.env == "dev" ? [1] : []
    content {
      resource_providers = false
    }
  }
}
