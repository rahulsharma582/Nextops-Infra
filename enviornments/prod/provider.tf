terraform {
  required_version = ">= 1.5.0"

  backend "azurerm" {
    resource_group_name  = "rahul-rg"
    storage_account_name = "stgnextops321"
    container_name       = "tfstate"
    use_azuread_auth     = true
    key                  = "prod.tfstate"
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}
