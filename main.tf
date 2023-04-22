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

module "aks" {
  count  = var.enable_aks ? 1 : 0
  source = "./modules/aks"

  name                = local.name
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  vnet_id             = module.network.vnet_id
  subnet_id           = module.network.aks_subnet_id
  tags                = local.tags
}

module "database" {
  count  = var.deployment_mode == "primary" ? 1 : 0
  source = "./modules/database"

  name                = "${var.project_name}-postgres"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  subnet_id           = module.network.database_subnet_id
  private_dns_zone_id = module.network.database_dns_zone_id
  admin_username      = var.db_admin_username
  admin_password      = var.db_admin_password #gitleaks:allow
  tags                = local.tags

  depends_on = [module.network]
}
