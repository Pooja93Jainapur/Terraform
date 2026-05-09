provider "azurerm" {
  features {}
}

terraform{
    backend "azurerm" {
        resource_group_name  = "rg-dev"
        storage_account_name = "stodevrage"
        container_name       = "tfstate"
        key                  = "terraform.tfstate"
    }
}