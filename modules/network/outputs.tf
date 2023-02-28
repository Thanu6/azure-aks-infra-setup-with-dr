output "vnet_id" {
  value = azurerm_virtual_network.main.id
}

output "vnet_name" {
  value = azurerm_virtual_network.main.name
}

output "aks_subnet_id" {
  value = azurerm_subnet.aks.id

  depends_on = [
    azurerm_subnet_nat_gateway_association.aks,
    azurerm_subnet_route_table_association.aks,
  ]
}

output "database_subnet_id" {
  value = azurerm_subnet.database.id
}

output "database_dns_zone_id" {
  value      = azurerm_private_dns_zone.database.id
  depends_on = [azurerm_private_dns_zone_virtual_network_link.database]
}

output "nat_gateway_public_ip" {
  value = azurerm_public_ip.nat.ip_address
}
