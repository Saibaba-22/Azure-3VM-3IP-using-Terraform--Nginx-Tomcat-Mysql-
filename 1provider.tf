#version block 
terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.56.0"
    }
  }
}


# provider block 
provider "azurerm" {
  features {}
    # configuration options
    client_id = "client_id"
    client_secret = "client_secret"
    tenant_id = "tenant_id"
    subscription_id = "subscription_id"
}

# backend block 
terraform {
  backend "azurerm" {
    access_key = "access_key"
    storage_account_name = "account_name"
    container_name = "container_name"
    key = "prod.terraform.tfstate"
  }
}
