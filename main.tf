locals {
  name = "${var.project_name}-${var.deployment_mode}"
  tags = {
    Project     = var.project_name
    Environment = var.deployment_mode
    ManagedBy   = "Terraform"
  }
}

resource "azurerm_resource_group" "main" {
  name     = "${local.name}-rg"
  location = var.location
  tags     = local.tags
}

module "network" {
  source = "./modules/network"

  name                = local.name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  vnet_cidr           = var.vnet_cidr
  tags                = local.tags
}

