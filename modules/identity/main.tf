resource "azuread_user" "users" {
  for_each = var.user_list

  user_principal_name   = "${each.value.user_principal_name}@${each.value.directory_name}"
  display_name          = each.value.display_name
  mail_nickname         = each.value.user_principal_name
  password              = each.value.password
  force_password_change = true
}

resource "azurerm_role_assignment" "role_assignment" {
  for_each = var.user_list

  principal_id         = azuread_user.users[each.key].object_id
  role_definition_name = each.value.role
  scope                = var.virtual_machine_ids[each.value.resource_name].virtual_machine_id
}

# 1st add role assignment of 'User Administrator' in entra for terraform app (Home > Default Directory | Roles and administrators > Roles and administrators | All roles > User Administrator)
# this is aloow you to create users but you cannot assign roles to them
# 2nd assign role assignment of 'User Administrator' in subscription to terraform app.