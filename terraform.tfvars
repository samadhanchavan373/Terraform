resource_grps = {
  network-rg = {
    location = "North Europe"
  }
  logging-rg = {
    location = "UK South"
  }
  storage-rg = {
    location = "North Europe"
  }
  security-rg = {
    location = "UK South"
  }
  db-rg = {
    location = "North Europe"
  }
}

environment = {
  production-hub-network = {
    virtual_network_address_space = "10.0.0.0/16"
    resource_group_name           = "network-rg"
    location                      = "North Europe"
    subnets = {
      Gateway = {
        subnet_address_prefix        = "10.0.1.0/24"
        network_security_group_rules = []
      }
      AzureBastion = {
        subnet_address_prefix        = "10.0.2.0/24"
        network_security_group_rules = []
      }
      AzureFirewallSubnet = {
        subnet_address_prefix        = "10.0.3.0/24"
        network_security_group_rules = []
      }
    }
  }
  app-network = {
    virtual_network_address_space = "10.1.0.0/16"
    resource_group_name           = "network-rg"
    location                      = "North Europe"
    subnets = {
      App = {
        subnet_address_prefix = "10.1.0.0/24"
        network_security_group_rules = [
          {
            priority                   = 1000
            destination_port_range     = "*"
            access                     = "Deny"
            protocol                   = "Tcp"
            source_port_range          = "*"
            destination_address_prefix = "*"
            source_address_prefix      = "*"
          }
        ]
      }
      Web = {
        subnet_address_prefix        = "10.1.1.0/24"
        network_security_group_rules = []
      }
    }
  }
}

log-analytics-workspace = {
  security-log-workspace = {
    resource_group_name = "logging-rg"
    location            = "UK South"
  }
  central-log-workspace = {
    resource_group_name = "logging-rg"
    location            = "UK South"
  }
}


storage-account = {
  securitystac = {
    resource_group_name = "security-rg"
    location = "UK South"
    account_tier = "Standard"
    account_replication_type = "LRS"
    account_kind = "StorageV2"
    is_hns_enabled = false
  }
  dataenginestac = {
    resource_group_name = "storage-rg"
    location = "North Europe"
    account_tier = "Standard"
    account_replication_type = "LRS"
    account_kind = "StorageV2"
    is_hns_enabled = true
  }
} 


dbapp-environment = {
  production = {
    server = {
      engsqlserver = {
        resource_group_name = "db-rg"
        location            = "Central India"
        database = {
          datadb = {
            sku = "S0"
          }
        }
      }
      centralsqlserver = {
        resource_group_name = "db-rg"
        location            = "Central India"
        database = {
          centralsqldb = {
            sku = "S0"
          }
        }
      }
    }
  }
}


keyvaults = {
  securityvault = {
      resource_group_name = "security-rg"
      location = "UK South"
    }
  }

  policies = {
   "Allowed resource types" = {
      resource_group_name = "network-rg"
      parameter_name = "ListOfResourceTypesAllowed"
      parameter_value = "microsoft.compute/virtualmachines" # will not delete exisiting resources 
    }
  }