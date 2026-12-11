#create a file provider.tf by clcking on the plus icon and give the name copy from line 6 till 19
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0" #in prod do not forget to put the plugin version to avoid unexpected changes in the future
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
}