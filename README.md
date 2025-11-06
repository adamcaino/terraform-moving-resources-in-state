# Terraform Moving Resources in State

Hands-on guide to moving Terraform resources in state files - rename, refactor, and reorganize modules safely using the `moved` block.

## Overview

This repository demonstrates how to use Terraform's `moved` block to safely refactor your infrastructure code without recreating resources. Examples include:

- Moving single instance resources
- Moving resources created with `count`
- Moving resources created with `for_each`
- Moving module instances (single and looped)

## Prerequisites

- Terraform >= 1.1 (required for `moved` block support)
- Azure CLI (authenticated)
- An Azure subscription

## Getting Started

### 1. Deploy Initial Infrastructure

Navigate to the `terraform` directory and deploy the starting configuration:

```bash
cd terraform
terraform init
terraform apply -auto-approve
```

This creates resources with their original names (e.g., `resource_group_1`, `virtual_network`).

### 2. Review the Moved Block Examples

Open `terraform/resources/moved.tf` to see examples of `moved` blocks for different scenarios:

- **Single resource**: `resource_group_1` → `rg`
- **Count-based resources**: `resource_groups_count[0]` → `rg_count[0]`
- **For-each resources**: `resource_groups_for_each["1"]` → `rg_for_each["1"]`
- **Modules**: `module.virtual_network` → `module.vnet`
- **Looped modules**: `module.virtual_networks_count[0]` → `module.vnet_count[0]`

### 3. Move the Resource Files

- Move the `resources_start.tf` file to the `resources` directory to hide it from Terraform.
- Move the `resources_moved.tf` file to the `terraform` directory to enable Terraform to recognize the refactored resources.
- Move the `moved.tf` file to the `terraform` directory to enable Terraform to recognize the resource name changes.

### 4. Plan and Apply

Run `terraform plan` to verify that Terraform will move resources instead of recreating them:

```bash
terraform plan
```

You should see output indicating resources will be **moved**, not destroyed and recreated. Apply the changes:

```bash
terraform apply -auto-approve
```

### 5. Clean Up Moved Blocks (Optional)

After a successful apply, you can safely remove `moved.tf` as the state has been updated:

```bash
rm moved.tf
terraform plan # Should show no changes
```

## Key Takeaways

- The `moved` block updates Terraform state without touching actual infrastructure
- Always run `terraform plan` first to verify expected behavior
- For looped resources, create a `moved` block for each instance
- `moved` blocks can be removed after successful state migration
- No downtime or resource recreation occurs when using `moved` correctly

## Cleanup

To destroy all resources:

```bash
terraform destroy -auto-approve
```