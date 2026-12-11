resource "azurerm_subnet" "web_subnet" {
  for_each = var.instance #select * from instance object variable
  name                 = "${local.resource_name_prefix}-${each.value.subnet_name}"
  resource_group_name  = azurerm_resource_group.myrg.name
  virtual_network_name = azurerm_virtual_network.web_vnet.name
  address_prefixes     = [each.value.subnet_address_prefix] #select from instance where subnet_address_prefix = "
}