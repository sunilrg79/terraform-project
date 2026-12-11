locals {
  resource_name_prefix = "${var.business_unit}-${var.environment}"
  #if i call resource_name_prefix 
  #sap-dev
  #i am creating a prefix for all my resource. 

  project_tags = {                  #project tag is name
    environment   = var.environment #expression but expression should be in key value format
    business_unit = var.business_unit
    Owner         = "platform-team"
    MangedBy      = "Terraform Team"
    Finance       = "Platform Team"
  }
}