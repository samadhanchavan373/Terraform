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
        script_name          = string
      }))
    }))
  }))
}

variable "storage_account_details" {
  type = map(string)
}

variable "container_names" {
  type = list(string)
}

variable "blobs" {
  type = map(object({
    container_name = string
    blob_location  = string
  }))
}


variable "firewall_nat_rules" {
  type = map(object({
    
    destination_port_number = number
  }))
}

variable "firewall_aplication_rule_collection" {
  type = map(object({
    allow_urls = list(string)
    }))
}