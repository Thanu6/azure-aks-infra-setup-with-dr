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