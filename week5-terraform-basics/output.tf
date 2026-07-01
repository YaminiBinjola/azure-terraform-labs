output "resource_group_name" {
  description = "Name of the created resource group"
  value       = azurerm_resource_group.main.name
}

output "vnet_id" {
  description = "ID of the created VNet"
  value       = azurerm_virtual_network.main.id
}

output "subnet_ids" {
  description = "IDs of the created subnets"
  value = {
    web = azurerm_subnet.web.id
    db  = azurerm_subnet.db.id
  }
}