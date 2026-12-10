locals {
  is_nonprod = var.env == "dev"
  # The nonprod module input supplies Medium criticality but emits environment=staging.
  # HMCTS tagging policy only allows "development" for dev resources, not "dev".
  zr_acr_tags = local.is_nonprod ? merge(module.tags.common_tags, { environment = "development" }) : module.tags.common_tags
}

module "tags" {
  source       = "git::https://github.com/hmcts/terraform-module-common-tags.git?ref=master"
  environment  = local.is_nonprod ? "nonprod" : lower(var.env)
  product      = var.product
  builtFrom    = var.builtFrom
  expiresAfter = var.expiresAfter
}
