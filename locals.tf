locals {
  virtual_network_details = [
    {
      virtual_network_name          = "${terraform.workspace}-network"
      virtual_network_address_space = var.environment[terraform.workspace].virtual_network_address_space
    }
  ]

  subnet_details = (flatten([
      for subnet_key, subnet in var.environment[terraform.workspace].subnets : {
        subnet_name           = subnet_key
        virtual_network_name  = "${terraform.workspace}-network"
        subnet_address_prefix = subnet.subnet_address_prefix
      }
    
  ]))

  network_interface_details = (flatten([
      for subnet_key, subnet in var.environment[terraform.workspace].subnets : [
        for network_interface in subnet.network_interfaces : {
          network_interface_name = network_interface.name
          subnet_name            = subnet_key
        }
      ]
    ]
  ))

  virtual_machine_details = (flatten([
      for subnet_key, subnet in var.environment[terraform.workspace].subnets : [
        for network_interface in subnet.network_interfaces : {
          network_interface_name = network_interface.name
          virtual_machine_name = network_interface.virtual_machine_name
        }
      ]
    ]
  ))
}
