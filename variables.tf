variable "resource_grp_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_grp_location" {
  description = "Location of the resource group"
  type        = string
}


variable "network_security_group_rules" {
  description = "Network security group rules"
  type = list(object({
    priority               = number
    destination_port_range = string
  }))
}

variable "environment" {
  type = map(object({
    virtual_network_address_space = string
    subnets = map(object({
      subnet_address_prefix = string
      network_interfaces = list(object({
        name                 = string
        virtual_machine_name = string
      }))
    }))
  }))
}