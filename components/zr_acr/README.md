# Zone-Redundant Azure Container Registry Component

This component manages zone-redundant Azure Container Registries (ACRs).

By default, it looks up the resource group named by `zr_resource_group_name`.
Set `create_resource_group = true` to create and manage it in this component,
using `location`. If the group already exists, use the lookup or import it into
this component's Terraform state before managing it.
Switching from `true` to `false` after creation plans to destroy the managed
group; review the plan and transfer state ownership before changing the setting.

## Features

- Zone redundancy enabled by default
- Requires Premium SKU (zone redundancy is only supported on Premium)

## Usage

Add ACR configuration to the appropriate environment tfvars file:

```hcl
zr_resource_group_name = "cnp-acr-zr-rg"
zr_subscription_id     = "test"

zr_acr = {
  hmctssbox = {
    sku           = "Premium"
  }
}
```

Zone redundancy is automatically enabled for all ACRs in this component.

CI runs `tfswitch` from this component directory. Keep
[`.terraform-version`](./.terraform-version) and the exact `required_version`
in [`00-init.tf`](./00-init.tf) aligned when upgrading Terraform.

## Non-production deployment

`zr_dev_acr` uses `environments/dev/dev.tfvars` and
`DTS-SHAREDSERVICES-DEV-WIF`. The AzureRM provider deploys to DCD-CNP-DEV;
the Shared Services connection is also used by the pipeline to locate and
authenticate to the independent dev state in HMCTS-CONTROL. Verify the backend
account, resource group, and the
`UK South/cft-platform/acr-build-infrastructure/dev/zr_acr/terraform.tfstate`
key in `subscription-tfstate` before apply. Do not migrate any existing state.

The production snapshot is the baseline for Premium in UK South, zone
redundancy, one-day untagged-manifest retention, and public network access
(default `Allow` with no IP rules). Export and Azure AD authentication as ARM
are enabled; quarantine, trust, and soft delete are disabled. No registry
identity, customer-managed encryption key, or new registry diagnostics are
proposed.

The dev deployment differs deliberately:

- `AbacRepositoryPermissions` is set on creation and the admin account is
  disabled. Anonymous pull remains disabled, and no roles are copied or added.
- Common tags use input `nonprod` for `criticality=Medium`. The dev registry and
  managed resource group override only the resulting `environment` tag to `dev`.
- Docker Hub cache credentials, credential sets, and Key Vault access policies
  are not configured. This avoids reading the sandbox vault or granting new
  access during registry provisioning. The follow-up cache story must configure
  a vault approved for dev and update the credential validation to allow it.
  Existing prod and sandbox caches still require credentials.

Recheck resource-group ownership, registry name availability, policy, and WIF
deployment access, then review the full plan matrix. Before first deployment
only the dev RG and ACR may be added (only the ACR if the RG is managed
elsewhere). All existing stages must show no changes.

For the approved dev apply, manually queue `master` with `devOnly: true` and
`overrideAction: apply`; this selects only Precheck and dev, so the explicit
apply action never reaches the six existing ACR stages. The dev stage is
skipped on automatic `master` runs because the shared template can otherwise
auto-apply even when the action is `plan`. Existing stages retain their current
behavior; coordinate the merge-triggered run separately. Verify the registry
and its ABAC mode in Azure Portal, then rerun all seven plans for no changes.

## Optional Role Assignments

You can optionally assign roles to principals for specific ZR ACRs by adding role_assignments to each ACR:

```hcl
zr_acr = {
  hmctssbox = {
    sku           = "Premium"
    admin_enabled = false
    role_assignments = {
      "push-role" = {
        principal_id         = "<object_id_of_principal>"
        role_definition_name = "AcrPush"
      }
      "pull-role" = {
        principal_id         = "<another_object_id>"
        role_definition_name = "AcrPull"
      }
    }
  }
}
```

Omit or leave `role_assignments` empty to skip role assignments for an ACR.
