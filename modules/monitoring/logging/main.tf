resource "random_integer" "logsworkspace_name_suffix" {
  min = 100000
  max = 999999
}

resource "azurerm_log_analytics_workspace" "logsworkspace" {
  name                = "log-analytics-workspace-${random_integer.logsworkspace_name_suffix.result}"
  location            = var.resource_grp_location
  resource_group_name = var.resource_grp_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_monitor_data_collection_rule" "data_collection_rule" {
  name                = "Collect-Windows-Event-Logs"
  resource_group_name = var.resource_grp_name
  location            = var.resource_grp_location
  kind                = "Windows"

  destinations {
    log_analytics {
      workspace_resource_id = azurerm_log_analytics_workspace.logsworkspace.id
      name                  = "destination-workspace"
    }
  }

  data_flow {
    streams      = ["Microsoft-Event"]
    destinations = ["destination-workspace"]
  }

  data_sources {
    windows_event_log {
      streams = ["Microsoft-Event"]
      x_path_queries = [
        "System!*[System[(Level=1 or Level=2 or Level=3 or Level=4 or Level=5)]]",
      ]
      name = "eventLogsDataSource"
    }
  }

  timeouts {
    create = "15m"
    update = "15m"
    read   = "5m"
    delete = "15m"
  }
}

resource "azurerm_monitor_data_collection_rule_association" "data_collection_rule_association" {
  for_each                = var.virtual_machine_ids
  name                    = "dcr-${each.key}"
  data_collection_rule_id = azurerm_monitor_data_collection_rule.data_collection_rule.id
  target_resource_id      = each.value.virtual_machine_id
}

resource "azurerm_role_assignment" "ama_monitoring_publisher" {
  for_each             = var.virtual_machine_ids
  scope                = azurerm_monitor_data_collection_rule.data_collection_rule.id
  role_definition_name = "Monitoring Metrics Publisher"
  principal_id         = each.value.principal_id
}

resource "azurerm_virtual_machine_extension" "azure_monitor_agent" {
  for_each                   = var.virtual_machine_ids
  name                       = "AzureMonitorWindowsAgent"
  virtual_machine_id         = each.value.virtual_machine_id
  publisher                  = "Microsoft.Azure.Monitor"
  type                       = "AzureMonitorWindowsAgent"
  type_handler_version       = "1.0"
  auto_upgrade_minor_version = true
  automatic_upgrade_enabled  = true

  depends_on = [
    azurerm_monitor_data_collection_rule_association.data_collection_rule_association,
    azurerm_role_assignment.ama_monitoring_publisher
  ]
}
