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
  type        = list(object({  
    priority = number   
    destination_port_range = string  
  }))
}

variable "virtual_network_details" {
  type = list(object({
    virtual_network_name = string
    virtual_network_address_space = string
  }))
}

variable "subnet_details" {
  type = list(object({
    subnet_name = string
    virtual_network_name = string
    subnet_address_prefix = string
  }))
}

variable "network_interface_details" {
  type = list(object({
    network_interface_name = string
    subnet_name = string
  }))
}
