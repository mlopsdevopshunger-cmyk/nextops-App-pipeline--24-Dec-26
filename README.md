# Nextop Azure Infrastructure

Terraform project for deploying the Nextop application infrastructure to Azure in Dev, QA, and Prod environments.

## Repository structure

```text
.
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── output.tf
│   │   ├── provider.tf
│   │   ├── terraform.tfvars
│   │   └── variables.tf
│   ├── QA/
│   │   ├── main.tf
│   │   ├── provider.tf
│   │   ├── terrafform.tfvars
│   │   └── variable.tf
│   └── prod/
│       ├── main.tf
│       ├── provider.tf
│       ├── terrafform.tfvars
│       └── variable.tf
└── modules/
    ├── azurerm_resource_group/
    │   ├── main.tf
    │   └── variable.tf
    ├── azurerm_virtual_network/
    │   ├── main.tf
    │   └── variable.tf
    ├── azurerm_subnet/
    │   ├── main.tf
    │   └── variable.tf
    └── azurerm_ubuntu_virtual_machine/
        ├── main.tf
        └── variable.tf
```

Each environment calls the shared modules from its own `main.tf`. The module dependency order is:

```text
Resource Group -> Virtual Network -> Subnet -> Ubuntu Virtual Machine
```

## Resources created

The modules create:

- Azure Resource Group
- Azure Virtual Network
- Subnet
- Ubuntu Linux Virtual Machine
- Static Standard Public IP
- Network Interface
- Network Security Group with an SSH rule restricted by source CIDR

The VM module looks up the subnet by name, attaches its ID to the NIC, attaches the Public IP to the NIC, and associates the NSG with the NIC.

## Environment backends

Each environment uses the same Azure storage account, but a different Blob container for its Terraform state.

| Environment | Backend container | State key |
|---|---|---|
| Dev | `nextops-devtfstate` | `terraform.tfstate` |
| QA | `nextops-qatfstate` | `terraform.tfstate` |
| Prod | `nextops-prodtfstate` | `terraform.tfstate` |

Create each backend container in the storage account before running `terraform init`. Keep backend access restricted to authorized identities. Terraform state can contain sensitive values.

## Prerequisites

- Terraform installed
- Azure CLI installed
- Access to the Azure subscription and required resource groups
- Backend storage account and environment containers created
- A trusted public IP/CIDR for SSH access, if password-based SSH remains enabled

Authenticate and select the intended subscription:

```powershell
az login
az account set --subscription "<subscription-id>"
```

## Environment input values

Environment tfvars files provide map values for:

- `rg_name`: Resource Group name and location
- `virtual_networks`: VNet name, location, Resource Group, and address space
- `subnets`: Subnet name, Resource Group, VNet, and address prefixes
- `vms`: VM name, Resource Group, location, size, admin username/password, subnet/VNet names, SSH source CIDR, and image details

The VM module expects these image fields in every VM map entry:

```hcl
image_publisher
image_offer
image_sku
image_version
```

The SSH source field must be a real trusted public IP/CIDR, for example `198.51.100.25/32`. Replace example or placeholder CIDRs before deployment.

## Running Terraform

Run Terraform from the environment directory you intend to deploy.

### Dev

```powershell
Set-Location environments/dev
terraform init
terraform fmt -check
terraform validate
terraform plan
```

### QA

The current QA tfvars filename is `terrafform.tfvars`, so pass it explicitly:

```powershell
Set-Location environments/QA
terraform init
terraform fmt -check
terraform validate
terraform plan -var-file="terrafform.tfvars"
```

### Prod

The current Prod tfvars filename is `terrafform.tfvars`, so pass it explicitly:

```powershell
Set-Location environments/prod
terraform init
terraform fmt -check
terraform validate
terraform plan -var-file="terrafform.tfvars"
```

Review the plan and confirm the subscription, backend, environment, and proposed changes before applying:

```powershell
terraform apply -var-file="terrafform.tfvars"
```

For Dev, use `terraform plan` and `terraform apply` from the Dev directory, where `terraform.tfvars` is loaded automatically.

## Security

- Never commit real passwords, tokens, or other credentials to Git.
- The Dev tfvars file currently contains a plaintext VM password. Treat it as exposed and rotate it. If it was committed, remove it from repository history as well.
- Protect Terraform state with restricted Azure RBAC and storage network access controls. Enable appropriate state recovery/versioning protections.
- The VM currently uses password-based authentication and has a Public IP. Restrict SSH to a trusted source CIDR. For Prod, prefer SSH keys and private access (for example, Azure Bastion) over public SSH.
- Keep local tfvars files containing secrets out of version control.

## Checks to resolve before deployment

Review these configuration issues before applying:

1. The Resource Group module currently reads `rg_namm`, while environment values use `rg_name`. Make the field names match.
2. Dev VM values need the image fields required by the VM module.
3. Dev declares `vm_admin_password` as a required environment variable, while the VM password is also supplied inside `vms`. Remove the unused variable or use one consistent password input approach.
4. QA and Prod use the filename `terrafform.tfvars`. Terraform does not auto-load that name; keep using `-var-file`, or rename it to `terraform.tfvars`.
5. Replace QA/Prod SSH source IP placeholders with the real trusted public IP/CIDR.
6. Ensure the backend containers exist and the selected Azure identity can access them before initialization.

## Destroying an environment

Destroy only after confirming you are in the correct environment directory, subscription, and backend. Review the destroy plan before confirming:

```powershell
terraform plan -destroy
terraform destroy
```

Destroying an environment removes the resources managed by that environment's Terraform state.
