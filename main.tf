locals {
  name = "${var.project_name}-${var.deployment_mode}"
  tags = {
    Project     = var.project_name
    Environment = var.deployment_mode
    ManagedBy   = "Terraform"
  }
}

