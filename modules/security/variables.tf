variable "keyvaults"  {
 type = map(object({
  resource_group_name = string
  location = string
 }))
}

variable "policies" {
  type = map(object({
    resource_group_name = string
    parameter_name = string
    parameter_value = string
  }))
}