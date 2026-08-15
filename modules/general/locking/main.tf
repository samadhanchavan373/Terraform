data "azurerm_subscription" "current" { 
}

resource "azurerm_management_lock" "resource_lock" {
  for_each = var.resource_list
  name = "${each.key}-locck"
  scope ="subscriptions/${data.azurerm_subscription.current.id}/resourceGroups/${var.resource_grp_name}/providers/${each.value.resource_type}/${each.key}"
  lock_level = "CanNotDelete"
  notes = "This lock is applied to prevent deletion"
}
