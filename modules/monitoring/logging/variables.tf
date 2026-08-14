variable "resource_grp_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_grp_location" {
  description = "Location of the resource group"
  type        = string
}

variable "virtual_machine_ids" {
  description = "IDs of the virtual machines"
  type = map(object({
    virtual_machine_id = string
    principal_id       = string
  }))
}