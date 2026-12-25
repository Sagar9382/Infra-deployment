terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-state"
    storage_account_name = "storagestate"
    container_name       = "containerstate"
    key                  = "dev.terraform.tfstate"
    
  }
}

provider "azurerm" {
  features {}
}
