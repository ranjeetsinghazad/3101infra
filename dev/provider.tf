terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.57.0"
    }
  }
   backend "azurerm" {
    resource_group_name  = "3101rg"
    storage_account_name = "rsazadrg"
    container_name       = "rscontainer"
    key                  = "update.terraform.tfstate"
  }

}

provider "azurerm" {
  features {}

  subscription_id = "9efe6bb2-67ea-4d86-b015-fb690dd6ba1c"
}