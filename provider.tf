provider "azurerm" {
  features {}
  # Prefer Azure CLI or env vars: ARM_CLIENT_ID, ARM_CLIENT_SECRET, ARM_TENANT_ID, ARM_SUBSCRIPTION_ID
  client_id       = ""
  client_secret   = ""
  tenant_id       = "fb2148d0-ca47-4bd8-88f9-d06e824b3d32"
  subscription_id = "7684024a-96e4-4650-bc78-4944723e69d5"
}

provider "local" {}
