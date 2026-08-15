
variable "resource_grp_name" {
  description = "Name of the resource group"
  type        = string
}

variable "resource_list" {
  type = map(object({
    resource_type = string
  }))
}