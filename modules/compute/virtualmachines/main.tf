resource "azurerm_windows_virtual_machine" "webvms" {
  count               = var.virtual_machine_count
  name                = "webvm-${count.index + 1}"
  resource_group_name = var.resource_grp_name
  location            = var.resource_grp_location
  size                = "Standard_B1s"
  admin_username      = "linuxadmin"
  admin_password      = "testTEST@1234"
  network_interface_ids = [var.virtual_network_interfaces_ids[count.index]]

  identity {
    type = "SystemAssigned"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-Datacenter"
    version   = "latest"
  }
}