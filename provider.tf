terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "3.0.2"
    }
  }
}

provider "azurerm" {
  features {}
  client_id       = "da79638c-0b23-4aea-a12c-b0de64e5db7c"
  client_secret   = ""
  tenant_id       = "fb2148d0-ca47-4bd8-88f9-d06e824b3d32"
  subscription_id = "7684024a-96e4-4650-bc78-4944723e69d5"
}

provider "local" {}

provider "azuread" {
  client_id     = "da79638c-0b23-4aea-a12c-b0de64e5db7c"
  client_secret = ""
  tenant_id     = "fb2148d0-ca47-4bd8-88f9-d06e824b3d32"
}

