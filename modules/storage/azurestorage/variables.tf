variable "storage-account" {
  type = map(object({
    resource_group_name = string
    location            = string
    account_tier        = string
    account_replication_type = string
    account_kind = string
    is_hns_enabled = bool
  }))
}