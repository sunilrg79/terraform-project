/*
resource "azurerm_public_ip" "web_public_ip" {
    for_each = var.instance #select * from instance object variable
  name                = "${local.resource_name_prefix}-${each.key}-public-ip"
  location            = azurerm_resource_group.myrg.location #this public ip need a location
  resource_group_name = azurerm_resource_group.myrg.name     #this public ip required a resource group name to create the public ip inside the resource group
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.project_tags
}
*/