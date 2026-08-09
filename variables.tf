variable "resource_grp_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_grp_location" {
  description = "Location of the resource group"
  type        = string
}


variable "network_security_group_rules" {
  description = "List of security rules for the network security group"
  type = list(object({
    priority               = number
    destination_port_range = string
  }))
}


variable "environment" {
  type = map(object({
    virtual_network_name = string
    virtual_network_address_prefix = string
    subnet_count = number
    network_interfaces_count = number
    public_ip_count = number
    virtual_machine_count = number
  })  )
}

variable "virtual_network_peering" {
  type = map(object({
    virtual_network_key = string
    destination_virtual_network_name = string
  }))
}