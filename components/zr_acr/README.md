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
Public network access is disabled by default. The existing dev, sandbox, and
production configurations explicitly set `public_network_access_enabled = true`
to preserve the reviewed registry settings.

CI runs `tfswitch` from this component directory. Keep
[`.terraform-version`](./.terraform-version) and the exact `required_version`
in [`00-init.tf`](./00-init.tf) aligned when upgrading Terraform.

## Docker Hub credential references

Dev, Sandbox and Production all build versionless secret URIs from the existing
Key Vault's URI and the secret names in their tfvars. Terraform looks up vault
metadata, not secret values. Production keeps `cftptl-intsvc`; Sandbox and Dev
use `cftsbox-intsvc` in PTL Sandbox. This component manages a `Get`/`List`
access policy for each credential set's system-assigned identity. No cache
rules are added here.

## Non-production deployment

`zr_dev_acr` uses `environments/dev/dev.tfvars` and
`DTS-SHAREDSERVICES-DEV-WIF`. The AzureRM provider deploys to DCD-CNP-DEV.

The production snapshot is the baseline for Premium in UK South, zone
redundancy, one-day untagged-manifest retention, and public network access
(default `Allow` with no IP rules). Export and Azure AD authentication as ARM
are enabled; quarantine, trust, and soft delete are disabled. No registry
identity, customer-managed encryption key, or new registry diagnostics are
proposed.

The dev deployment differs deliberately:

- `AbacRepositoryPermissions` is set on creation and the admin account is
  disabled. Anonymous pull remains disabled, and no registry roles are copied
  or added.
- Common tags use input `nonprod` for `criticality=Medium`. The dev registry and
  managed resource group override only the resulting `environment` tag to
  `development`, the value HMCTS tagging policy allows for dev.
- The Dev vault provider skips subscription-level provider registration and
  resource-provider validation so a vault-scoped grant is sufficient.

Dev WIF has `Key Vault Contributor` on `cftsbox-intsvc` so it can write the
credential set's access policy, matching Sandbox and Production. These role
assignments are managed in
[azure-devops-service-connections](https://github.com/hmcts/azure-devops-service-connections/blob/master/service-connections.yaml).

## Optional Role Assignments

You can optionally assign roles to principals for specific ZR ACRs by adding role_assignments to each ACR.
Each entry is a principal with a list of roles; one role assignment is created per principal and role:

```hcl
zr_acr = {
  hmctssbox = {
    sku           = "Premium"
    admin_enabled = false
    role_assignments = {
      "jenkins-mi" = {
        principal_id = "<object_id_of_principal>"
        roles        = ["AcrPull", "Contributor"]
      }
      "developers" = {
        principal_id   = "<group_object_id>"
        roles          = ["AcrPull"]
        principal_type = "Group"
      }
    }
  }
}
```

Role assignment keys take the form `<acr>-<principal key>-<role>`, lowercased with spaces replaced by hyphens
(e.g. `hmctssbox-jenkins-mi-acrpull`). On registries with `role_assignment_mode = "AbacRepositoryPermissions"`,
use the ABAC repository roles (e.g. `Container Registry Repository Reader`); they are assigned without conditions,
so they apply to every repository in the registry.

Omit or leave `role_assignments` empty to skip role assignments for an ACR.
