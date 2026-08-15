variable "resource_grp_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_grp_location" {
  description = "Location of the resource group"
  type        = string
}

variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}

variable "vnet_address_prefix" {
  description = "Address prefix for the virtual network"
  type        = string
}

variable "vnet_subnet_count" {
  description = "Number of subnets for the virtual network"
  type        = number
}

variable "public-ip-count" {
  description = "Number of public IPs to create"
  type        = number
}

variable "network-interfaces-count" {
  description = "Number of network interfaces to create"
  type        = number
}

variable "network_security_group_rules" {
  description = "List of security rules for the network security group"
  type = list(object({
    priority               = number
    destination_port_range = string
  }))
}

variable "virtual_machine_count" {
  description = "Number of virtual machines to create"
  type        = number
}



variable "metrix_alerts" {
  type = map(object({
    scope = string
    metric_namespace = string
    metric_name = string
    aggregation = string
    operator = string
    threshold = number
    }))
}


variable "user_list" {
  description = "List of users to add to the virtual machines"
  type        = map(object({  
    directory_name = string
    user_principal_name = string
    display_name = string
    mail = string
    password = string
    role = string
    resource_type = string
    resource_name = string
  }))
}


variable "resource_list" {
  type = map(object({
    resource_type = string
  }))
}