resource "azurerm_user_assigned_identity" "cluster" {
  name                = "${var.name}-aks-identity"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
}

