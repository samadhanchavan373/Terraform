resource_grp_name     = "app-grp-lb"
resource_grp_location = "Central India"


network_security_group_rules = [
  {
    priority               = 100
    destination_port_range = "22"
  },
  {
    priority               = 200
    destination_port_range = "80"
  }
]

environment = {
  app-network = {
    virtual_network_address_space = "10.0.0.0/16"
    subnets = {
      web = {
        subnet_address_prefix = "10.0.0.0/24"
        network_interfaces = [
          {
            name                 = "web-nic-01"
            virtual_machine_name = "web-vm-01"
            script_name          = "install.web.ssh"
          }
        ]
      }
      app = {
        subnet_address_prefix = "10.0.1.0/24"
        network_interfaces = [
          {
            name                 = "app-nic-02"
            virtual_machine_name = "app-vm-01"
            script_name          = "install.web.ssh"
          }
        ]
      }
    }
  }
}

storage_account_details = {
  storage_account_prefix   = "samadhanst"
  account_tier             = "Standard"
  account_replication_type = "LRS"
  account_kind             = "StorageV2"
}

container_names = ["scripts", "data"]

blobs = {
  "install.web.ssh" = {
    container_name = "scripts"
    blob_location  = "./modules/compute/virtualmachines/install_web.ssh"
  }
}


firewall_nat_rules = {
  web-nic-01 = {
    destination_port_number = 4001
  }
  app-nic-02 = {
    destination_port_number = 4002
  }
}

firewall_aplication_rule_collection = {
  web-nic-01 = {
    allow_urls = ["www.google.com", "www.youtube.com", "www.facebook.com", "www.microsoft.com"]
  }
  app-nic-02 = {
    allow_urls = ["www.google.com"]
  }
}