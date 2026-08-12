variable "resource_grp_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_grp_location" {
  description = "Location of the resource group"
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the virtual network"
  type        = string
}


variable "subnet_ids" {   
  description = "List of subnet IDs"
  type        = list(string)  
}

variable "firewall_nat_rules" {
  type = map(object({
    
    destination_port_number = number
  }))
}

variable "private_ip_addresses-of-network-interfaces" {
  type = map(object({
    private_ip_address = string
  }))
}

variable "firewall_aplication_rule_collection" {
  type = map(object({
    allow_urls = list(string)
    }))
}