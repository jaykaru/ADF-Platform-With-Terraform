terraform {
  required_version = "~> 1.13.0"

  backend "azurerm" {
  }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.2, < 5.0"
    }
  }
}

provider "azurerm" {
  features {

  }
  # I kept the Terraform Storage provisioning path simple so the provider could create the initial raw and curated containers without introducing another data-plane RBAC bootstrap dependency.
  storage_use_azuread = false
}
