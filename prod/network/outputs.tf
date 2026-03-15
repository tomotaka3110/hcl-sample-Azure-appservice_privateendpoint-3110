output "vnet_main_id" { value = azurerm_virtual_network.vnet.id }
output "subnet_appgw_id" { value = azurerm_subnet.subnet_appgw.id }
output "subnet_pe_id" { value = azurerm_subnet.subnet_pe.id }
output "subnet_bastion_id" { value = azurerm_subnet.subnet_bastion.id }
output "subnet_appsvc_integ_id" { value = azurerm_subnet.subnet_appsvc_integ.id }
output "resource_group_name" { value = azurerm_resource_group.rg.name }
output "location" { value = azurerm_resource_group.rg.location }
