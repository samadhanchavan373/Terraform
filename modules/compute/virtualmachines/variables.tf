variable "resource_grp_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_grp_location" {
  description = "Location of the resource group"
  type        = string
}

variable "virtual_machine_details" {
  type = list(object({
    virtual_machine_name   = string
    script_name            = string
    network_interface_name = string
  }))
}

variable "network_interface_ids" {
  type = map(string)
}

variable "container_name" {
  type = string
}

variable "storage_account_name" {
  type = string
}
