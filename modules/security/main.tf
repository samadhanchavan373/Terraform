resource "random_integer" "kv_suffix" {
  min = 100000
  max = 999999
}

data "azurerm_client_config" "current" {} 

resource "azurerm_key_vault" "keyvault" {
  for_each = var.keyvaults
  name = "${each.key}${random_integer.kv_suffix.result}"
  resource_group_name = each.value.resource_group_name
  location = each.value.location
  purge_protection_enabled = false
  soft_delete_retention_days = 7
  sku_name = "standard"
  tenant_id = data.azurerm_client_config.current.tenant_id

}

data "azurerm_policy_definition" "policy_definition" {
  for_each = var.policies
  display_name  = each.key
}

resource "random_integer" "policy_assignment_suffix" {
  min = 100
  max = 999
}

data "azurerm_resource_group" "resource_group" {
  for_each = var.policies
  name = each.value.resource_group_name
}

resource "azurerm_resource_group_policy_assignment" "policy_assignment" {
  for_each = var.policies
 name = "Assign-policy-${random_integer.policy_assignment_suffix.result}"
 policy_definition_id = data.azurerm_policy_definition.policy_definition[each.key].id
 resource_group_id = data.azurerm_resource_group.resource_group[each.key].id

  parameters = <<PARAMS
  {
    "${each.value.parameter_name}": {
      "value": ["${each.value.parameter_value}"]
    }
  }
  PARAMS
}