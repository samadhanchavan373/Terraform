variable "resource_grp_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_grp_location" {
  description = "Location of the resource group"
  type        = string
}

variable "application_gateway_details" {  
  type = list(string)
}

variable "backend_application_pool_details" {
  type = map(object({
    network_interface_name = string
  }))
}



variable "network_interface_details" {
  type = list(object({
    network_interface_name = string
    subnet_name = string
  }))
}