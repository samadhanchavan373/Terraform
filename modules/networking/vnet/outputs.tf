output "network_interface_ids" {
  value = {
    for name, nic in azurerm_network_interface.network-interfaces : name => nic.id
  }
}
