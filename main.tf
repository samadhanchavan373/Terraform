
module "resource-group" {
  source                = "./modules/general/resourcegroup"
  resource_grp_name     = var.resource_grp_name
  resource_grp_location = var.resource_grp_location
}

module "network" {
  source                       = "./modules/networking/vnet"
  resource_grp_name            = var.resource_grp_name
  resource_grp_location        = var.resource_grp_location
  network_security_group_rules = var.network_security_group_rules
  virtual_network_details      = local.virtual_network_details
  subnet_details               = local.subnet_details
  network_interface_details    = local.network_interface_details
  depends_on                   = [module.resource-group] #imp
}


module "virtual-machine" {
  source                  = "./modules/compute/virtualmachines"
  resource_grp_name       = var.resource_grp_name
  resource_grp_location   = var.resource_grp_location
  virtual_machine_details = local.virtual_machine_details
  network_interface_ids   = module.network.network_interface_ids
  container_name          = "scripts"
  storage_account_name    = module.storage-account.storage_account_name
  depends_on              = [module.network, module.storage-account]
}


module "storage-account" {
  source                  = "./modules/storage/azurestorage"
  resource_grp_name       = var.resource_grp_name
  resource_grp_location   = var.resource_grp_location
  storage_account_details = var.storage_account_details
  container_names         = var.container_names
  blobs                   = var.blobs
  depends_on              = [module.resource-group]

}


module "firewall" {
  source                                     = "./modules/networking/firewall"
  resource_grp_name                          = var.resource_grp_name
  resource_grp_location                      = var.resource_grp_location
  virtual_network_name                       = "app-network"
  subnet_ids                                 = module.network.subnet_ids
  private_ip_addresses-of-network-interfaces = module.network.private_ip_addresses-of-network-interfaces
  firewall_nat_rules                         = var.firewall_nat_rules
  firewall_aplication_rule_collection        = var.firewall_aplication_rule_collection
  depends_on                                 = [module.network]
}

output "private_ip_addresses-of-network-interfaces" {
  value = module.network.private_ip_addresses-of-network-interfaces
}
