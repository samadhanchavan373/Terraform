resource "azurerm_public_ip" "app_gateway_public_ip" {
  name = "gateway-public-ip"
  resource_group_name = var.resource_grp_name
  location = var.resource_grp_location
  allocation_method = "Static"
  sku = "Standard"
  sku_tier = "Regional"
}

resource "azurerm_subnet" "app_gateway_subnet" {
  name = var.application_gateway_details[1]
  resource_group_name = var.resource_grp_name
  virtual_network_name = var.application_gateway_details[0]
  address_prefixes = [var.application_gateway_details[2]]
}

data "azurerm_network_interface" "network_interface" {
  for_each = {for networkinterface in var.network_interface_details: networkinterface.network_interface_name => networkinterface}
  name = each.key
  resource_group_name = var.resource_grp_name
}

resource "azurerm_application_gateway" "network" {
  name                = "app-appgateway"
  resource_group_name = var.resource_grp_name
  location            = var.resource_grp_location

  sku {
    name     = "Standard_v2"
    tier     = "Standard_v2"
    capacity = 2
  }

  gateway_ip_configuration {
    name      = "gateway-ip-configuration"
    subnet_id = azurerm_subnet.app_gateway_subnet.id
  }

  frontend_port {
    name = "frontend-port"
    port = 80
  }

  frontend_ip_configuration {
    name                 = "frontend-ip-configuration"
    public_ip_address_id = azurerm_public_ip.app_gateway_public_ip.id
  }

  dynamic "backend_address_pool" {
    for_each = var.backend_application_pool_details
    content {
      name = "${backend_address_pool.key}-backend-address-pool"
      ip_addresses = [
        data.azurerm_network_interface.network_interface[backend_address_pool.value.network_interface_name].private_ip_address
      ]
    }
  }

  backend_http_settings {
    name                  = "http-setting"
    cookie_based_affinity = "Disabled"
    path                  = ""
    port                  = 80
    protocol              = "Http"
    request_timeout       = 60
  }

  http_listener {
    name                           = "listener"
    frontend_ip_configuration_name = "frontend-ip-configuration"
    frontend_port_name             = "frontend-port"
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = "request-routing-rule"
    priority                   = 100
    rule_type                  = "PathBasedRouting"
    http_listener_name         = "listener"
    url_path_map_name          = "RoutingPath"
  }

  url_path_map {
    name = "RoutingPath"
    default_backend_address_pool_name = "images-backend-address-pool"
    default_backend_http_settings_name = "http-setting"
    
    dynamic path_rule {
      for_each = var.backend_application_pool_details
      content {
        name = "${path_rule.key}-path-rule"
        paths = ["/${path_rule.key}/*"]
        backend_address_pool_name = "${path_rule.key}-backend-address-pool"
        backend_http_settings_name = "http-setting"
      }
    }

  }
}