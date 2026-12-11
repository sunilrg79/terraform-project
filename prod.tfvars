resource_group_name = "rg-kyn-RGS"
resource_group_location = "East US"
vnet_name = "kyn-vnet"
vnet_address_space = ["10.0.0.0/16"]
environment = "prod"
business_unit = "sap"

instance = {
  vm1 = {
    subnet_name           = "web-subnet-1"
    subnet_address_prefix = "10.0.1.0/24"
    zone                  = "1"
    vm_size               = "Standard_D2als_v6" # AMD
  }
  vm2 = {
    subnet_name           = "web-subnet-2"
    subnet_address_prefix = "10.0.2.0/24"
    zone                  = "2"
    vm_size               = "Standard_D2ls_v6" # AMD
  }
}