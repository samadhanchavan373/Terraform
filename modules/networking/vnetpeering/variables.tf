variable "resource_grp_name" {
  description = "Name of the resource group"
  type        = string
}


variable "source_virtual_network_name" {
  description = "Name of the source virtual network"
  type        = string
}

variable "destination_virtual_network_name" {
  description = "Name of the destination virtual network"
  type        = string
}

variable "destination_virtual_network_id" {
  description = "ID of the destination virtual network"
  type        = string
}