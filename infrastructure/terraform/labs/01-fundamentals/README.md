# Lab 01 - Terraform Fundamentals

## Objective

Explore Terraform's resource lifecycle, execution plans, state
management and declarative infrastructure principles using the
built-in terraform_data resource.

## Prerequisites

- Terraform >= 1.6.0 and < 2.0.0
- jq
- Bash or Zsh

No cloud account or external infrastructure provider is required.

## Architecture

```mermaid
flowchart LR
    A[main.tf] --> B[Terraform Core]
    B --> C[Built-in Terraform Provider]
    C --> D[terraform_data.platform]
    B <--> E[Local State]
    D --> F[Outputs]
```

## Configuration

| Attribute | Value |
|---|---|
| Project | ArenaPulse |
| Environment | development |
| Region | eu-west-1 |
| Nodes | 6 |
| Replacement trigger | v1 |

These values represent configuration data only.
No virtual machines or cloud resources are provisioned.

## Initialization

```bash
terraform init
terraform fmt -check
terraform validate
```

## Deployment

```bash
terraform plan -out=platform.tfplan
terraform show platform.tfplan
terraform apply platform.tfplan
```

## Inspecting State

```bash
terraform state list
terraform state show terraform_data.platform
terraform show
```

## Outputs

```bash
terraform output
terraform output -raw platform_id
terraform output -json platform_configuration
```

## Execution Plan Analysis

```bash
terraform show -json platform.tfplan |
  jq '.resource_changes[]? | {
    address,
    actions: .change.actions
  }'
```

## Lifecycle Experiments

| Experiment | Expected behaviour |
|---|---|
| Modify input attributes | In-place update |
| Modify triggers_replace | Resource replacement |
| Enable create_before_destroy | Create replacement first |
| Enable prevent_destroy | Reject destructive plans |
| Configure ignore_changes | Ignore selected attribute updates |
| Request explicit replacement | Replace the resource on demand |
| Destroy and recreate | Reproduce the desired configuration |

## Idempotency

```bash
terraform plan -detailed-exitcode
echo $?
```

| Exit code | Meaning |
|---|---|
| 0 | No changes |
| 1 | Planning error |
| 2 | Changes detected |

## Explicit Replacement

```bash
terraform plan \
  -replace=terraform_data.platform \
  -out=replacement.tfplan

terraform show replacement.tfplan
```

Review the saved plan before applying it.

## Cleanup

```bash
terraform plan -destroy -out=destroy.tfplan
terraform show destroy.tfplan
```

Verify that only terraform_data.platform is scheduled for deletion.

```bash
terraform apply destroy.tfplan
```

## Security Considerations

Terraform state files, backups and saved execution plans are
excluded from version control because they may contain sensitive
information.

This laboratory uses a local backend and is intended for
individual learning.

## Concepts Covered

- Declarative configuration
- HCL syntax
- Resource identity
- Execution plans
- State management
- State lineage and serial numbers
- Resource replacement
- Lifecycle rules
- Idempotency
- JSON processing
- Infrastructure recreation
