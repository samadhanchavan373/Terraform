resource "azurerm_monitor_action_group" "action_group" {
  name                = "email-action-group"
  resource_group_name = var.resource_grp_name
  location            = var.resource_grp_location
  short_name          = "email-alert"
  email_receiver {
    name                    = "email-alert-name"
    email_address           = "samadhanchavan373@gmail.com"
    use_common_alert_schema = true
  }
}

resource "azurerm_monitor_metric_alert" "metric_alert" {
  for_each            = var.metrix_alerts
  name                = each.key
  resource_group_name = var.resource_grp_name
  scopes              = [var.virtual_machine_ids[each.value.scope].virtual_machine_id]
  description         = "Metric alert for ${each.key}-${each.value.metric_name}-${each.value.aggregation}-${each.value.operator}-${each.value.threshold}"

  criteria {
    metric_namespace = each.value.metric_namespace
    metric_name      = each.value.metric_name
    aggregation      = each.value.aggregation
    operator         = each.value.operator
    threshold        = each.value.threshold
  }
  action {
    action_group_id = azurerm_monitor_action_group.action_group.id
  }
}
