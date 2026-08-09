resource "azurerm_virtual_network_peering" "peering-connection" {
  name                      = "${var.source_virtual_network_name}-to-${var.destination_virtual_network_name}"
  resource_group_name       = var.resource_grp_name
  virtual_network_name      = var.source_virtual_network_name
  remote_virtual_network_id = var.destination_virtual_network_id
}