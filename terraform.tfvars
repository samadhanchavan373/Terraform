resource_grp_name     = "grp"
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
  dev = {
    virtual_network_address_space = "10.0.0.0/16"
    subnets = {
      web = {
        subnet_address_prefix = "10.0.0.0/24"
        network_interfaces = [
          {
            name                 = "web-nic-01"
            virtual_machine_name = "web-vm-01"
          }
        ]
      }
      app = {
        subnet_address_prefix = "10.0.1.0/24"
        network_interfaces = [
          {
            name                 = "app-nic-02"
            virtual_machine_name = "app-vm-01"
          }
        ]
      }
    }
  }
  prod = {
    virtual_network_address_space = "10.1.0.0/16"
    subnets = {
      web = {
        subnet_address_prefix = "10.1.0.0/24"
        network_interfaces = [
          {
            name                 = "web-nic-01"
            virtual_machine_name = "web-vm-01"
          }
        ]
      }
      app = {
        subnet_address_prefix = "10.1.1.0/24"
        network_interfaces = [
          {
            name                 = "app-nic-02"
            virtual_machine_name = "app-vm-01"
          }
        ]
      }
    }
  }
}