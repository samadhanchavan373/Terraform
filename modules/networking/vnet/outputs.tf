output "network_interface_ids" {
  value = {
    for name, nic in azurerm_network_interface.network-interfaces : name => nic.id
  }
}

output "subnet_ids" {
  value = values(azurerm_subnet.network-subnets)[*].id
}

output "private_ip_addresses-of-network-interfaces" {
  value = {for nic in azurerm_network_interface.network-interfaces : 
  nic.name => ({
    private_ip_address = nic.private_ip_address
  })
  
  }
}