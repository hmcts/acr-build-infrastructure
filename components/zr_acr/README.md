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
use `cftsbox-intsvc` in PTL Sandbox. The existing Production and Sandbox
credential sets and their `Get`/`List` vault access policies remain managed by
this component. No cache rules are added here.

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
  disabled. Anonymous pull remains disabled, and no registry roles are copied
  or added.
- Common tags use input `nonprod` for `criticality=Medium`. The dev registry and
  managed resource group override only the resulting `environment` tag to `dev`.
- The Dev vault provider skips subscription-level provider registration and
  resource-provider validation so the pipeline only needs vault-scoped `Reader`
  to look up the vault URI.

The Dev WIF `Reader` assignment is managed separately in
`azure-devops-service-connections`; it must be effective before Dev can plan.
It does not grant secret access. After the credential set exists, its own
system-assigned identity needs a separately approved Key Vault access policy
with secret `Get` before cache use. In access-policy mode this allows reading
all secrets in the vault, not just the two Docker Hub references. Confirm
ownership and scope before deployment; this component does not write that
policy for Dev.

Recheck resource-group ownership, registry name availability, policy, and WIF
deployment access, then review the full plan matrix before merging. Only the
dev RG (if managed here), ACR, and Docker Hub credential set may be added.
All existing stages must show no changes.

PR runs and manual runs with `overrideAction: plan` are plan-only. An automatic
`master` run generates a fresh plan and applies it, even when `overrideAction`
defaults to `plan`. Treat the first merge as the dev deployment. After it runs,
verify the registry and its ABAC mode in Azure Portal, then rerun all seven
plans to confirm no changes.

To apply only dev in a later approved manual run, queue `master` with
`overrideAction: apply` and replace `environment_components` with only the
`zr_dev_acr` entry. Do not apply with the default list: that includes the six
existing ACR stages. The [Azure Pipelines Run Pipeline API][run-pipeline] accepts
the list as an array in `templateParameters`. Preview the request with
`previewRun: true` and check that only Precheck and `zr_dev_acr` are present
before queuing it:

```json
{
  "resources": { "repositories": { "self": { "refName": "refs/heads/master" } } },
  "templateParameters": {
    "overrideAction": "apply",
    "environment_components": [
      {
        "deployment": "zr_dev_acr",
        "environment": "dev",
        "component": "zr_acr",
        "service_connection": "DTS-SHAREDSERVICES-DEV-WIF",
        "product": "cft-platform",
        "dependsOn": "Precheck"
      }
    ]
  }
}
```

[run-pipeline]: https://learn.microsoft.com/en-us/rest/api/azure/devops/pipelines/runs/run-pipeline?view=azure-devops-rest-7.1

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
