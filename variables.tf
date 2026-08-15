variable "resource_grps" {
  type = map(object({
    location = string
  }))
}

variable "environment" {
  type = map(object({
    virtual_network_address_space = string
    resource_group_name           = string
    location                      = string
    subnets = map(object({
      subnet_address_prefix = string
      network_security_group_rules = list(object({
        priority                   = number
        destination_port_range     = string
        access                     = string
        protocol                   = string
        source_port_range          = string
        destination_address_prefix = string
        source_address_prefix      = string
      }))
    }))
  }))
}

variable "log-analytics-workspace" {
  type = map(object({
    resource_group_name = string
    location            = string
  }))
}


variable "storage-account" {
  type = map(object({
    resource_group_name = string
    location            = string
    account_tier        = string
    account_replication_type = string
    account_kind = string
    is_hns_enabled = bool
  }))
}

variable "dbapp-environment" {
  type = map(object({
    server = map(object({
      resource_group_name = string
      location            = string
      database = map(object({
        sku = string
      }))
    }))
  }))
}


variable "keyvaults"  {
 type = map(object({
  resource_group_name = string
  location = string
 }))
}

variable "policies" {
  type = map(object({
    resource_group_name = string
    parameter_name = string
    parameter_value = string
  }))
}