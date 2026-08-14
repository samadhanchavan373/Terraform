variable "user_list" {
  description = "List of users to add to the virtual machines"
  type = map(object({
    directory_name      = string
    user_principal_name = string
    display_name        = string
    mail                = string
    password            = string
    role                = string
    resource_type       = string
    resource_name       = string
  }))
}

variable "virtual_machine_ids" {
  description = "Map of virtual machine names to resource IDs"
  type = map(object({
    virtual_machine_id = string
  }))
}
