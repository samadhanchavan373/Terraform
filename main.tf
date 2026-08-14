
module "resource-group" {
  source                = "./modules/general/resourcegroup"
  resource_grp_name     = var.resource_grp_name
  resource_grp_location = var.resource_grp_location
}

module "network" {
  source                       = "./modules/networking/vnet"
  resource_grp_name            = var.resource_grp_name
  resource_grp_location        = var.resource_grp_location
  vnet_name                    = var.vnet_name
  vnet_address_prefix          = var.vnet_address_prefix
  vnet_subnet_count            = var.vnet_subnet_count
  network-interfaces-count     = var.network-interfaces-count
  public-ip-count              = var.public-ip-count
  network_security_group_rules = var.network_security_group_rules
  depends_on                   = [module.resource-group] #imp
}



module "virtual-machines" {
  source                         = "./modules/compute/virtualmachines"
  resource_grp_name              = var.resource_grp_name
  resource_grp_location          = var.resource_grp_location
  virtual_machine_count          = var.virtual_machine_count
  virtual_network_interfaces_ids = module.network.virtual_network_interfaces_ids
  virtual_machines_ip_addresses  = module.network.public_ip_addresses
  depends_on                     = [module.network]
}

module "alerts" {
  source                = "./modules/monitoring/alerts"
  resource_grp_name     = var.resource_grp_name
  resource_grp_location = var.resource_grp_location
  virtual_machine_ids   = module.virtual-machines.virtual_machine_ids
  metrix_alerts         = var.metrix_alerts
  depends_on            = [module.virtual-machines]
}

module "logging" {
  source                = "./modules/monitoring/logging"
  resource_grp_name     = var.resource_grp_name
  resource_grp_location = var.resource_grp_location
  virtual_machine_ids   = module.virtual-machines.virtual_machine_ids
  depends_on            = [module.virtual-machines]
}

/*module "identity" {
  source              = "./modules/identity"
  user_list           = var.user_list
  virtual_machine_ids = module.virtual-machines.virtual_machine_ids
  depends_on          = [module.virtual-machines]
}*/