resource "azurerm_public_ip" "lb_public_ip" {
  
  name                = "${local.resource_name_prefix}-lbpublicip"
  location            = azurerm_resource_group.myrg.location #this public ip need a location
  resource_group_name = azurerm_resource_group.myrg.name     #this public ip required a resource group name to create the public ip inside the resource group
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.project_tags
}

#lets create the load balancer
resource "azurerm_lb" "web_lb" {
  name                = "${local.resource_name_prefix}-lb"
  location            = azurerm_resource_group.myrg.location #this vnet need a location
  resource_group_name = azurerm_resource_group.myrg.name 

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = azurerm_public_ip.lb_public_ip.id #we are attaching the public ip to the load balancer
  }
}
#lets create the load balancer backend pool
resource "azurerm_lb_backend_address_pool" "web_lb_backend_pool" {
  name                = "${local.resource_name_prefix}-lb-backend-pool"
  loadbalancer_id     = azurerm_lb.web_lb.id
}

#create the health probe
resource "azurerm_lb_probe" "web_lb_probe" {
  name                = "${local.resource_name_prefix}-lb-probe"
  loadbalancer_id     = azurerm_lb.web_lb.id
  protocol            = "Tcp"
  port                = 80 #prot 80
 # path                = "/var/www/html/index.html" #path to check the health of the backend pool
  interval_in_seconds = 30 #every 30 second it will ping your port 80
  number_of_probes    = 4 #2 minutes if 4 times it is not responding then it will mark the backend pool as unhealthy
}

#lets create the load balancer rule
resource "azurerm_lb_rule" "web_lb_rule" {
  name                           = "${local.resource_name_prefix}-lb-rule"
  loadbalancer_id                = azurerm_lb.web_lb.id
  protocol                       = "Tcp"
  frontend_port                  = 80 #lb port 443
  backend_port                   = 80 #if it is tomcat
  frontend_ip_configuration_name = azurerm_lb.web_lb.frontend_ip_configuration[0].name
  backend_address_pool_ids        = [azurerm_lb_backend_address_pool.web_lb_backend_pool.id]
  probe_id                       = azurerm_lb_probe.web_lb_probe.id
  load_distribution              = "Default"
  idle_timeout_in_minutes          = 4
}
resource "azurerm_network_interface_backend_address_pool_association" "backend_pool_association" {
    for_each = var.instance #select * from instance object variable
  network_interface_id    = azurerm_network_interface.web_nic[each.key].id
  ip_configuration_name   = azurerm_network_interface.web_nic[each.key].ip_configuration[0].name
  backend_address_pool_id = azurerm_lb_backend_address_pool.web_lb_backend_pool.id
}

output "lb_public_ip" {
  value = azurerm_public_ip.lb_public_ip.ip_address
}