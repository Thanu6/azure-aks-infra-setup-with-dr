resource "azurerm_postgresql_flexible_server" "main" {
  name                         = var.name
  location                     = var.location
  resource_group_name          = var.resource_group_name
  version                      = "14"
  delegated_subnet_id          = var.subnet_id
  private_dns_zone_id          = var.private_dns_zone_id
  administrator_login          = var.admin_username
  administrator_password       = var.admin_password #gitleaks:allow
  sku_name                     = "GP_Standard_D2s_v3"
  storage_mb                   = 32768
  backup_retention_days        = 14
  geo_redundant_backup_enabled = true
  tags                         = var.tags

  lifecycle {
    precondition {
      condition     = try(length(var.admin_password) >= 16, false)
      error_message = "Provide a PostgreSQL administrator password of at least 16 characters."
    }
  }
}
