variable "log-analytics-workspace" {
  type = map(object({
    resource_group_name = string
    location            = string
  }))
}
