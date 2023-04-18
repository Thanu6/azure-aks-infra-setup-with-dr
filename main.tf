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

