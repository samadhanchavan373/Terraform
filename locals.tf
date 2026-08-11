locals {
  virtual_network_details = (flatten([
    for virtualnetwork_key, virtualnetwork in var.environment :
    {
      virtual_network_name          = virtualnetwork_key
      virtual_network_address_space = virtualnetwork.virtual_network_address_space
    }
  ]))

  subnet_details = (flatten([
    for virtualnetwork_key, virtualnetwork in var.environment : [
      for subnet_key, subnet in virtualnetwork.subnets : {
        subnet_name           = subnet_key
        virtual_network_name  = virtualnetwork_key
        subnet_address_prefix = subnet.subnet_address_prefix
      }
    ]
  ]))

  network_interface_details = (flatten([
    for virtualnetwork_key, virtualnetwork in var.environment : [
      for subnet_key, subnet in virtualnetwork.subnets : [
        for network_interface in subnet.network_interfaces : {
          network_interface_name = network_interface.name
          subnet_name            = subnet_key
        }
      ]
    ]
  ]))

  virtual_machine_details = (flatten([
    for virtualnetwork_key, virtualnetwork in var.environment : [
      for subnet_key, subnet in virtualnetwork.subnets : [
        for network_interface in subnet.network_interfaces : {
          network_interface_name = network_interface.name
          virtual_machine_name = network_interface.virtual_machine_name
          script_name = network_interface.script_name
        }
      ]
    ]
  ]))
}
