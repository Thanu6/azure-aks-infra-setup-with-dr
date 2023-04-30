output "resource_group_name" {
  value = azurerm_resource_group.main.name
}

output "virtual_network_name" {
  value = module.network.vnet_name
}

output "aks_cluster_name" {
  value = var.enable_aks ? module.aks[0].name : null
}

output "database_fqdn" {
  value = var.deployment_mode == "primary" ? module.database[0].fqdn : null
}

output "database_subnet_id" {
  value = module.network.database_subnet_id
}

output "database_private_dns_zone_id" {
  value = module.network.database_dns_zone_id
}

output "nat_gateway_public_ip" {
  value = module.network.nat_gateway_public_ip
}
