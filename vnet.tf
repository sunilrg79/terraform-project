resource "azurerm_virtual_network" "web_vnet" {
  name                = "${local.resource_name_prefix}-${var.vnet_name}"
  location            = azurerm_resource_group.myrg.location #this vnet need a location
  resource_group_name = azurerm_resource_group.myrg.name     #this vnet required a resource group name to create the vnet inside the resource group
  address_space       = var.vnet_address_space
  tags                = local.project_tags
}