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
      images = {
        subnet_address_prefix = "10.0.0.0/24"
        network_interfaces = [
          {
            name                 = "images-nic"
            virtual_machine_name = "images-vm"
            script_name          = "install.web_images.ssh"
          }
        ]
      }
      videos = {
        subnet_address_prefix = "10.0.1.0/24"
        network_interfaces = [
          {
            name                 = "videos-nic"
            virtual_machine_name = "videos-vm"
            script_name          = "install.web_videos.ssh"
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
  "install.web_images.ssh" = {
    container_name = "scripts"
    blob_location  = "./modules/compute/virtualmachines/install_web_images.ssh"
  },
  "install.web_videos.ssh" = {
    container_name = "scripts"
    blob_location  = "./modules/compute/virtualmachines/install_web_videos.ssh"
  }
}

application_gateway_details = [
  "app-network", "app-gateway-subnet", "10.0.10.0/24"
]

backend_application_pool_details = {
  "images" = {
    network_interface_name = "images-nic"
  }
  "videos" = {
    network_interface_name = "videos-nic"
  }
}