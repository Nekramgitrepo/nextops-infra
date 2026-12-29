terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "rg-storage-demo"
    storage_account_name = "demoblobstore2026"
    container_name       = "my-files"
    key                  = "dev.tfstate"

  }
}

provider "azurerm" {
  features {

  }

}



