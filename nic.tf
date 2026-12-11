resource "azurerm_network_interface" "web_nic" {
    for_each = var.instance #select * from instance #ramesh noor
  name                = "${local.resource_name_prefix}-${each.key}-nic"
  #"${local.resource_name_prefix}-ramesh-nic"
   #"${local.resource_name_prefix}-noor-nic"
  location            = azurerm_resource_group.myrg.location #this nic need a location
  resource_group_name = azurerm_resource_group.myrg.name     #this nic required a resource group name to create the nic inside the resource group

  ip_configuration {
    name                          = "${each.key}-ipconfig" #ramesh noor
    
    subnet_id                     = azurerm_subnet.web_subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
    #public_ip_address_id          = azurerm_public_ip.web_public_ip[each.key].id
  }

  tags = local.project_tags
}