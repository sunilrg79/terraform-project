resource "azurerm_network_security_group" "web_nsg" {
  name                = "${local.resource_name_prefix}-nsg"
  location            = azurerm_resource_group.myrg.location #this vnet need a location
  resource_group_name = azurerm_resource_group.myrg.name     #this vnet required a resource group name to create the vnet inside the resource group
  tags                = local.project_tags
}

#attach the nsg with subnet 
resource "azurerm_subnet_network_security_group_association" "web_nsg_association" {
  for_each                  = var.instance #select * from instance object variable
  subnet_id                 = azurerm_subnet.web_subnet[each.key].id
  network_security_group_id = azurerm_network_security_group.web_nsg.id
}
#nsg rule 22 80 443 8080


#what will be the intial value to be provided to nsg rule priority and port number
locals {           #this local block is used for intializing the values for nsg rule priority and port number
  web_nsg_rule = { #named ramesh
    "110" : "22",
    "120" : "443",
    "130" : "80",
    "140" : "8080"
  }
}
resource "azurerm_network_security_rule" "web_nsg_rule" {
  for_each                    = local.web_nsg_rule
  name                        = "Rule_port_${each.value}" #Rule_port_22 Rule_port_443 Rule_port_80 Rule_port_8080
  priority                    = each.key                  #110 120 130 140
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = each.value #22 443 80 3389
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.myrg.name
  network_security_group_name = azurerm_network_security_group.web_nsg.name
}