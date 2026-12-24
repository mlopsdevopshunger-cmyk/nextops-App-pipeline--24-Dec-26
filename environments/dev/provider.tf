terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0.1"
    }
  }

  backend "azurerm" {
    resource_group_name     = "rg-axion-system"
    storage_account_name    = "rgaxionsystem26"
    container_name          = "nextops-devtfstate"
    key                     = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}