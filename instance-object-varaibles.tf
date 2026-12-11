variable "instance" {
  description = "configuration for multiple azure vm and their subnets"
  type = map(object({
    subnet_name = string
    subnet_address_prefix = string
    zone = string
    vm_size = string
  }))

default = {
    vm1 = { #ramesh
      subnet_name = "web-subnet1"
      subnet_address_prefix = "10.0.1.0/24"
      zone = "1"
      vm_size = "Standard_D2als_v6" #amd
    }
     vm2 = { #noor
      subnet_name = "web-subnet2"
      subnet_address_prefix = "10.0.2.0/24"
      zone = "2"
      vm_size = "Standard_D2ls_v6" #intel
    }
   
 }
}