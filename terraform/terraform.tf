terraform {
  required_version = ">= 1.1" // The 'moved' block was introduced in Terraform 1.1.0

  required_providers {
    azurerm = {} // Use the latest version of the AzureRM provider
  }

  backend "local" {
    path = "move_resources_demo.tfstate"
  }
}

provider "azurerm" {
  features {}

  subscription_id = var.subscription_id
}
