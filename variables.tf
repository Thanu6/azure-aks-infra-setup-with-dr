variable "project_name" {
  description = "Globally unique lowercase prefix for resource names."
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9]{2,19}$", var.project_name))
    error_message = "Use 3-20 lowercase letters or digits, starting with a letter."
  }
}

variable "location" {
  description = "Azure region for this deployment."
  type        = string
  default     = "centralindia"
}

variable "deployment_mode" {
  description = "Use recovery for the secondary region without creating a database."
  type        = string
  default     = "primary"

  validation {
    condition     = contains(["primary", "recovery"], var.deployment_mode)
    error_message = "Deployment mode must be primary or recovery."
  }
}

variable "enable_aks" {
  description = "Create AKS; set false to prepare recovery networking without a cluster."
  type        = bool
  default     = true
}

variable "vnet_cidr" {
  description = "A /16 IPv4 network for this region."
  type        = string
  default     = "10.40.0.0/16"

  validation {
    condition = try(
      cidrnetmask(var.vnet_cidr) == "255.255.0.0" &&
      cidrsubnet(var.vnet_cidr, 0, 0) == var.vnet_cidr &&
      !contains(["10.1.0.0/16", "172.17.0.0/16"], var.vnet_cidr),
      false
    )
    error_message = "Use an IPv4 /16 network that does not overlap the AKS service or Docker bridge CIDR."
  }
}

variable "db_admin_username" {
  description = "PostgreSQL administrator username."
  type        = string
  default     = "pgadminuser"
}

variable "db_admin_password" {
  description = "PostgreSQL administrator password; required for the primary deployment."
  type        = string
  sensitive   = true
  default     = null
}
