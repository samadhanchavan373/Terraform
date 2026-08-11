resource "azurerm_virtual_network" "virtual-network" {
  for_each = {for network in var.virtual_network_details : network.virtual_network_name => network}
  name                = each.key
  location            = var.resource_grp_location
  resource_group_name = var.resource_grp_name
  address_space       = [each.value["virtual_network_address_space"]]
}


resource "azurerm_subnet" "network-subnets" {
  for_each = {for subnet in  var.subnet_details : subnet.subnet_name => subnet}

  name                 = each.key
  resource_group_name  = var.resource_grp_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = [each.value.subnet_address_prefix]
  depends_on = [azurerm_virtual_network.virtual-network]
}


resource "azurerm_network_interface" "network-interfaces" {
 for_each = {for networkinterface in var.network_interface_details : networkinterface.network_interface_name => networkinterface}
  name                =  each.key
  location            = var.resource_grp_location
  resource_group_name = var.resource_grp_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.network-subnets[each.value.subnet_name].id
    private_ip_address_allocation = "Dynamic"
  }
  depends_on = [azurerm_subnet.network-subnets]
}

resource "azurerm_network_security_group" "network-security-group" {
  for_each = {for subnet in  var.subnet_details : subnet.subnet_name => subnet}
  name = "${each.key}-nsg"
  location            = var.resource_grp_location
  resource_group_name = var.resource_grp_name

  dynamic security_rule {
    for_each = toset(var.network_security_group_rules)
    content {   
    name                       = "Allow-${security_rule.value.destination_port_range}"
    priority                   = security_rule.value.priority
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = security_rule.value.destination_port_range
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
}

resource "azurerm_subnet_network_security_group_association" "subnet-nsg-associations" {
  for_each = {for subnet in  var.subnet_details : subnet.subnet_name => subnet}
  subnet_id                 = azurerm_subnet.network-subnets[each.key].id
  network_security_group_id = azurerm_network_security_group.network-security-group[each.key].id
  depends_on = [azurerm_subnet.network-subnets, azurerm_network_security_group.network-security-group]
}