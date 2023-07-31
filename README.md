# Azure AKS infrastructure

Terraform configuration for a private AKS environment with PostgreSQL and
disaster recovery.

## Architecture

![Azure architecture](docs/azure-architecture.png)

[Editable draw.io diagram](docs/azure-architecture.drawio)

## Resources

- VNet with separate AKS and delegated PostgreSQL subnets
- AKS subnet route table and NAT Gateway for outbound traffic
- Private AKS cluster with two nodes
- Private PostgreSQL Flexible Server with 14-day geo-redundant backups
- Private DNS zone for PostgreSQL

Azure uses an Internet next hop and NAT Gateway rather than a separate
Internet Gateway resource. The primary region is Central India; its paired
recovery region is South India.

## Deployment

This configuration pins AzureRM 3.37.0, Kubernetes 1.24, and PostgreSQL 14.
Kubernetes 1.24 is no longer supported for new AKS clusters; update and test
the versions before deploying today. Verify regional capacity and geo-backup
support for your subscription.

Authenticate to Azure and select the intended subscription. Copy `sample.tfvars`
to `terraform.tfvars` if you do not already have one, and choose a globally
unique `project_name`. Set `TF_VAR_db_admin_password` securely in your shell or
deployment environment; the value must satisfy Azure's password policy and be
at least 16 characters long. Do not put credentials in the sample file.

```sh
terraform init
terraform workspace new primary
terraform fmt -check -recursive
terraform validate
terraform plan -out=primary.tfplan
terraform apply primary.tfplan
terraform output
```

The workspace command is needed only once; use `terraform workspace select
primary` on subsequent runs. If using a remote backend, configure it before
initialization. Terraform state and saved plans contain the database password
and may contain AKS credentials. Restrict access and use encrypted storage.

The AKS API is private. `kubectl` needs connectivity and DNS resolution to the
VNet or a connected network; this configuration does not create a VPN or
access host. Azure RBAC permissions and quotas are required for deployment.

## Disaster recovery

Backups are replicated asynchronously to South India. There is no automatic
regional failover. Recovery depends on the most recent available geo-backup;
monitor backups and test restores. The AKS cluster, application images,
Kubernetes objects, secrets and traffic endpoints are not replicated.

Prepare recovery networking in a separate Terraform workspace and use a
non-overlapping VNet CIDR. Keep the recovery state accessible if the primary
region is unavailable; workspaces alone do not provide regional redundancy.
The recovery VNet, DNS, route table and NAT Gateway incur charges even when AKS
is disabled.

```sh
terraform workspace new recovery
terraform plan \
  -var="deployment_mode=recovery" \
  -var="location=southindia" \
  -var="vnet_cidr=10.41.0.0/16" \
  -var="enable_aks=false" \
  -out=recovery.tfplan
terraform apply recovery.tfplan
terraform output
```

Use the same `project_name` as the primary deployment. On subsequent runs,
select the recovery workspace and pass the same recovery values. The local
`terraform.tfvars` is also loaded automatically; the command-line values above
override it. Retain the recovery values in a separate, securely stored
`recovery.tfvars` for repeatable operations.

To recover after a regional outage:

1. Select the recovery workspace and apply the recovery configuration with
   `enable_aks=true`, using the same recovery region and VNet CIDR.
2. Geo-restore the primary PostgreSQL server through the Azure portal into
   South India. Choose the recovery VNet, delegated database subnet and private
   DNS zone shown in `terraform output`. The restore creates a new server and
   is not managed by this Terraform state.
3. Confirm private DNS and database connectivity, deploy the application and
   update database and traffic endpoints. Restore or recreate application
   secrets separately.

Use separate, resilient state storage and protect both state and backup access.
Geo-restore requires an available geo-backup and can take time; test the full
procedure before relying on it.
