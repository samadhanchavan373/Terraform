resource "random_integer" "sql_server_suffix" {
  min = 100000
  max = 999999
}


resource "azurerm_mssql_server" "sqlserver" {
  for_each = {for database_details in var.database_details : database_details.server_name => database_details}
  name = "${each.key}${random_integer.sql_server_suffix.result}"
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  version = "12.0"
  administrator_login = "sqladmin"
  administrator_login_password = "Azure@3456"
}

resource "azurerm_mssql_database" "sql_database" {
  for_each = {for database_details in var.database_details : database_details.database_name => database_details}
  name = each.key
  server_id = azurerm_mssql_server.sqlserver[each.value.server_name].id
  sku_name = each.value.sku
  max_size_gb = 2
  license_type = "LicenseIncluded"
}