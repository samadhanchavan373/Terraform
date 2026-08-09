resource_grp_name     = "app-grp-lb"
resource_grp_location = "Central India"


network_security_group_rules = [
  {
    priority               = 100
    destination_port_range = "22"
  },
  {
    priority               = 200
    destination_port_range = "80"
  }
]

environment = {
  app = {
    virtual_network_name           = "app-network"
    virtual_network_address_prefix = "10.0.0.0/16"
    subnet_count                   = 1
    network_interfaces_count       = 1
    public_ip_count                = 1
    virtual_machine_count          = 1
  },
  test = {
    virtual_network_name           = "test-vnet"
    virtual_network_address_prefix = "10.1.0.0/16"
    subnet_count                   = 1
    network_interfaces_count       = 1
    public_ip_count                = 1
    virtual_machine_count          = 1
  }
}

virtual_network_peering = {
  app-network = {
    virtual_network_key = "test"
    destination_virtual_network_name = "test-vnet"
  },
  test-vnet = {
    virtual_network_key = "app"
    destination_virtual_network_name = "app-network"
  }
}