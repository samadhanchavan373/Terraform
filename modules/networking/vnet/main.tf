resource "azurerm_virtual_network" "virtual-network" {
  for_each = {for network in var.virtual_network_details : network.virtual_network_name => network}
  name                = each.key
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  address_space       = [each.value.virtual_network_address_space]
}


resource "azurerm_subnet" "network-subnets" {
  for_each = {for subnet in var.subnet_details : subnet.subnet_name => subnet}
  name                 = "${each.key}-subnet"
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = [each.value.subnet_address_prefix]
  depends_on = [azurerm_virtual_network.virtual-network]
} 

resource "azurerm_network_security_group" "network-security-group" {

  for_each = {for subnet in var.network_security_group_rules : subnet.subnet_name => subnet if (length(subnet.network_security_group_rules) != 0)}
  name                = "${each.key}-nsg"
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  dynamic "security_rule" {
    for_each = toset(each.value.network_security_group_rules)
    content {
      name                       = "${security_rule.value.access}-${security_rule.value.protocol}"
      priority                   = security_rule.value.priority
      direction                  = "Inbound"
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }
  }
  depends_on = [azurerm_subnet.network-subnets]
}

resource "azurerm_subnet_network_security_group_association" "subnet-nsg-associations" {
  for_each = {for subnet in var.network_security_group_rules : subnet.subnet_name => subnet if (length(subnet.network_security_group_rules) != 0)}
  subnet_id                 = azurerm_subnet.network-subnets[each.key].id
  network_security_group_id = azurerm_network_security_group.network-security-group[each.key].id
  depends_on = [azurerm_subnet.network-subnets, azurerm_network_security_group.network-security-group]
}