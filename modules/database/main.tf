resource "azurerm_postgresql_flexible_server" "main" {
  name                         = var.name
  location                     = var.location
  resource_group_name          = var.resource_group_name
  version                      = "14"
  delegated_subnet_id          = var.subnet_id
  private_dns_zone_id          = var.private_dns_zone_id
  administrator_login          = var.admin_username
  administrator_password       = var.admin_password #gitleaks:allow
  storage_mb                   = 32768
}
