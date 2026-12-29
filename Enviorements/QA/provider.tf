terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "dark"
    storage_account_name = "darkstorage009"
    container_name       = "darkdeployment"
    key                  = "dev.tfstate"

  }
}

provider "azurerm" {
  features {

  }

}



