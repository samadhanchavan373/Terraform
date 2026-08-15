resource "random_integer" "azurerm_storage_account_suffix" {
  min = 100000
  max = 999999
}

resource "azurerm_storage_account" "storage-account" {
  for_each = var.storage-account
  name = "${each.key}${random_integer.azurerm_storage_account_suffix.result}"
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  account_tier = each.value.account_tier
  account_replication_type = each.value.account_replication_type
  account_kind = each.value.account_kind
  is_hns_enabled = each.value.is_hns_enabled
}