resource "azurerm_linux_virtual_machine" "linuxvm" {
  for_each                        = { for virtualmachine in var.virtual_machine_details : virtualmachine.virtual_machine_name => virtualmachine }
  name                            = each.key
  resource_group_name             = var.resource_grp_name
  location                        = var.resource_grp_location
  size                            = "Standard_D2als_v6"
  admin_username                  = "linuxadmin"
  disable_password_authentication = false
  admin_password                  = "testTEST@1234"
  network_interface_ids = [
    var.network_interface_ids[each.value.network_interface_name]
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

resource "azurerm_virtual_machine_extension" "vmextension" {
  for_each             = { for virtualmachine in var.virtual_machine_details : virtualmachine.virtual_machine_name => virtualmachine }
  name                 = "${each.key}-extension"
  virtual_machine_id   = azurerm_linux_virtual_machine.linuxvm[each.key].id
  publisher            = "Microsoft.Azure.Extensions"
  type                 = "CustomScript"
  type_handler_version = "2.0"

  settings = <<SETTINGS
    {
        "fileUris": ["https://${var.storage_account_name}.blob.core.windows.net/${var.container_name}/${each.value.script_name}"],
        "commandToExecute": "sh ${each.value.script_name}"
    }
SETTINGS
}
