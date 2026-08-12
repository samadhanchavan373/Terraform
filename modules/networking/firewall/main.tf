resource "azurerm_public_ip" "publicip" {
  name                = "firewall-public-ip"
  location            = var.resource_grp_location
  resource_group_name = var.resource_grp_name
  allocation_method   = "Static"
  sku                 = "Standard"
  sku_tier            = "Regional"
}


resource "azurerm_subnet" "firewall-subnet" {
  name                 = "AzureFirewallSubnet" # This is a fixed name for the firewall subnet
  resource_group_name  = var.resource_grp_name
  virtual_network_name = var.virtual_network_name
  address_prefixes     = ["10.0.10.0/24"]
}

resource "azurerm_firewall_policy" "firewall-policy" {
  name                = "firewall-policy"
  location            = var.resource_grp_location
  resource_group_name = var.resource_grp_name
}

resource "azurerm_firewall" "firewall" {
  name                = "firewall"
  location            = var.resource_grp_location
  resource_group_name = var.resource_grp_name
  sku_name            = "AZFW_VNet"
  sku_tier            = "Standard"
  firewall_policy_id  = azurerm_firewall_policy.firewall-policy.id
  depends_on          = [azurerm_firewall_policy.firewall-policy]

  ip_configuration {
    name                 = "firewall-ip-configuration"
    subnet_id            = azurerm_subnet.firewall-subnet.id
    public_ip_address_id = azurerm_public_ip.publicip.id
  }
}

# Custom route table attached to workload subnets (web/app).
# Without this, Azure sends internet traffic out its own default path and bypasses the firewall.
resource "azurerm_route_table" "route-table" {
  name                = "route-table"
  location            = var.resource_grp_location
  resource_group_name = var.resource_grp_name
}

# One custom route: "for these destinations, send packets to the firewall first".
resource "azurerm_route" "firewallroute" {
  name                   = "firewallroute"                                          # Route name inside the route table
  resource_group_name    = var.resource_grp_name
  route_table_name       = azurerm_route_table.route-table.name                     # Which route table this rule belongs to

  # Destination match: 0.0.0.0/0 = EVERY IPv4 address (the "default route").
  # Read it as: "if the VM is talking to anything on the internet, use this rule".
  # More-specific routes (e.g. VNet 10.0.0.0/16) still win for VM-to-VM traffic.
  address_prefix         = "0.0.0.0/0"

  # Next hop type: VirtualAppliance = "send to a NVA / Azure Firewall private IP"
  # (not Internet, not VnetLocal, not VirtualNetworkGateway).
  next_hop_type          = "VirtualAppliance"

  # Exact private IP of Azure Firewall inside AzureFirewallSubnet.
  # Packets matching address_prefix are forwarded here for inspection.
  next_hop_in_ip_address = azurerm_firewall.firewall.ip_configuration[0].private_ip_address
}

# Attach the route table to each workload subnet so VMs in web/app use the rule above.
resource "azurerm_subnet_route_table_association" "firewall-subnet-route-table-association" {
  for_each       = toset(var.subnet_ids) # web + app subnet IDs from the network module
  subnet_id      = each.value
  route_table_id = azurerm_route_table.route-table.id
}



resource "azurerm_firewall_policy_rule_collection_group" "firewall-policy-rule-collection-group" {
  name               = "firewall-policy-rule-collection-group"
  firewall_policy_id = azurerm_firewall_policy.firewall-policy.id
  priority           = 100

  nat_rule_collection {
    name     = "nat-rule-collection"
    priority = 300
    action   = "Dnat"

    dynamic "rule" {
      for_each = var.firewall_nat_rules

      content {
        name                = "Allow-${rule.key}-to-${rule.value.destination_port_number}"
        protocols           = ["TCP"]
        source_addresses    = ["106.222.234.249", "106.195.66.192"] # This is the ip of client machine (my laptop ip address, my phone)
        destination_address = azurerm_public_ip.publicip.ip_address
        destination_ports   = [rule.value.destination_port_number]
        translated_address  = var.private_ip_addresses-of-network-interfaces[rule.key].private_ip_address # This is the private IP address network interface of the virtual machine
        translated_port     = "22"
      }
    }

  }

  application_rule_collection {
    name     = "application-rule-collection"
    priority = 400
    action   = "Allow"

    dynamic "rule" {
      for_each = var.firewall_aplication_rule_collection

      content {
        name = "Allow-${rule.key}-to-most-common-urls"
        protocols {
          type = "Http"
          port = "80"
        }
        protocols {
          type = "Https"
          port = "443"
        }
        source_addresses  = [var.private_ip_addresses-of-network-interfaces[rule.key].private_ip_address]
        destination_fqdns = rule.value.allow_urls
      }
    }
  }
}
