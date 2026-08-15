variable "database_details" {
  type = list(object({
    server_name = string
    database_name = string
    resource_group_name = string
    location = string
    sku = string
  }))
}