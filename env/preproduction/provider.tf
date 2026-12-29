terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }

  backend "azurerm" {
    resource_group_name  = "rg-nextops-tfstate"
    storage_account_name = "nextopstfstatenk29"
    container_name       = "dev-tfstate"
    key                  = "terraform.tfstate"
  }
}

provider "azurerm" {
  features {}
}
