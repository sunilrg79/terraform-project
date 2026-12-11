resource "azurerm_linux_virtual_machine" "web_vm" {
    for_each = var.instance #select * from instance object variable
  name                = "${local.resource_name_prefix}-${each.key}-webvm"
  location            = azurerm_resource_group.myrg.location #this vnet need a location
  resource_group_name = azurerm_resource_group.myrg.name   
  size                = each.value.vm_size #get the vm size from instance object variable
  #each.value.vm_size 
  zone                = each.value.zone #get the vm zone from instance object variable
  admin_username      = "azureuser"
  network_interface_ids = [
    azurerm_network_interface.web_nic[each.key].id,
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("${path.module}/ssh-keys/terraform-azure.pem.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "ubuntu-pro"
    version   = "latest"
  }
  custom_data = filebase64("${path.module}/app.sh")
}
