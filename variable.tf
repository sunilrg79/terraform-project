variable "resource_group_name" {
  description = "this is the name of the resource group"
  type        = string
  default     = "rg-kyn-RGS"
}

variable "resource_group_location" {
  description = "this is the location of the resource group"
  type        = string
  default     = "East US"
}

variable "vnet_name" {
  description = "this is the name of the virtual network"
  type        = string
  default     = "kyn-vnet"
}

variable "vnet_address_space" {
  description = "this is the address space of the virtual network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_name" {
  description = "this is the name of the subnet"
  type        = string
  default     = "kyn-subnet"
}
variable "subnet_address_prefixes" {
  description = "this is the address prefixes of the subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "environment" {
  description = "this is the environment of the resource group"
  type        = string
  default     = "dev"
}

variable "business_unit" {
  type    = string
  default = "sap"
}