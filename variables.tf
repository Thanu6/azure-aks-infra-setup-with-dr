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

}

