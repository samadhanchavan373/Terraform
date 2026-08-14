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