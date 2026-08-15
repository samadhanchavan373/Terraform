resource_grp_name = "app-grp-lb"
resource_grp_location = "Central India"

vnet_name = "app-network"
vnet_address_prefix = "10.0.0.0/16"
vnet_subnet_count = 2
public-ip-count = 2
network-interfaces-count = 2

network_security_group_rules = [
  {
    priority               = 100
    destination_port_range = "3389"
  },
  {
    priority               = 200
    destination_port_range = "80"
  }
]

virtual_machine_count = 2

metrix_alerts = {
  "network-threshold-alert" = {
    scope = "webvm-1"
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name = "Network Out Total"
    aggregation = "Total"
    operator = "GreaterThan"
    threshold = 70000
  },
  "cpu-threshold-alert" = {
    scope = "webvm-2"
    metric_namespace = "Microsoft.Compute/virtualMachines"
    metric_name = "Percentage CPU"
    aggregation = "Average"
    operator = "GreaterThan"
    threshold = 70
  }
}

user_list = {
  "user1" = {
    directory_name = "samadhanchavan373gmail.onmicrosoft.com"
    user_principal_name = "user1"
    display_name = "User 1"
    mail = "user1@example.com"
    password = "Password123!"
    role = "Virtual Machine Contributor"
    resource_type = "Virtual Machine"
    resource_name = "webvm-1"
  }
  "user2" = {
    directory_name = "samadhanchavan373gmail.onmicrosoft.com"
    user_principal_name = "user2"
    display_name = "User 2"
    mail = "user2@example.com"
    password = "Password123!"
    role = "Reader"
    resource_type = "Virtual Machine"
    resource_name = "webvm-2"
  }
}

resource_list = {
  webvm-1 = {
    resource_type = "Microsoft.Compute/virtualMachines"
  }
  app-network = {
    resource_type = "Microsoft.Network/virtualNetworks"
  }
}