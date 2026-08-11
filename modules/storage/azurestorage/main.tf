resource "random_integer" "storage_account_suffix" {
  min = 900000
  max = 10000000
}

resource "azurerm_storage_account" "storage_account" {
  name                     = "${var.storage_account_details["storage_account_prefix"]}${random_integer.storage_account_suffix.result}"
  resource_group_name      = var.resource_grp_name
  location                 = var.resource_grp_location
  account_tier             = var.storage_account_details["account_tier"]
  account_replication_type = var.storage_account_details["account_replication_type"]
  account_kind             = var.storage_account_details["account_kind"]
}

resource "azurerm_storage_container" "storage_container" {
  for_each = toset(var.container_names)
  name                  = each.key
  storage_account_name  = azurerm_storage_account.storage_account.name
  container_access_type = "blob"
  depends_on = [azurerm_storage_account.storage_account]
}

resource "azurerm_storage_blob" "storage_blob" {  
  for_each = var.blobs
  name                   = each.key
  storage_container_name = each.value.container_name
  storage_account_name   = azurerm_storage_account.storage_account.name
  type                   = "Block"
  source                 = each.value.blob_location
  depends_on = [azurerm_storage_container.storage_container]
}
