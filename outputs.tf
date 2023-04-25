output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "virtual_network_name" {
  value = module.network.vnet_name
}

output "aks_cluster_name" {
  value = var.enable_aks ? module.aks[0].name : null
}

