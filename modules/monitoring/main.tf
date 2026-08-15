resource "random_integer" "azurerm_log_analytics_suffix" {
  min = 100000
  max = 999999
}

resource "azurerm_log_analytics_workspace" "log-analytics-workspace" {
  for_each = var.log-analytics-workspace
  name = "${each.key}-${random_integer.azurerm_log_analytics_suffix.result}"
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  sku = "PerGB2018"
  retention_in_days = 30
}