
data "azurerm_resource_group" "obaid" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_storage_account" "obdstorage" {
  name                     = var.storage_account_name
  resource_group_name      = data.azurerm_resource_group.obaid.name
  location                 = data.azurerm_resource_group.obaid.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
  }
}

