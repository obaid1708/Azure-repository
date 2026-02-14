
terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "3.110.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# terraform {
#   backend "azurerm" {
#     // resource_group_name  = "obaid-rg"
#     // storage_account_name = "my storageaccount"
#     // container_name       = "my container"
#     // key                  = "anyfilename.tfstate"
#   }
# }

