

module "resource-group" {
  source                = "./modules/general/resourcegroup"
  resource_grp_name     = "${terraform.workspace}-${var.resource_grp_name}"
  resource_grp_location = var.resource_grp_location
}

module "network" {
  source                       = "./modules/networking/vnet"
  resource_grp_name            = "${terraform.workspace}-${var.resource_grp_name}"
  resource_grp_location        = var.resource_grp_location
  network_security_group_rules = var.network_security_group_rules
  virtual_network_details      = local.virtual_network_details
  subnet_details               = local.subnet_details
  network_interface_details    = local.network_interface_details
  depends_on                   = [module.resource-group] #imp
}


module "virtual-machine" {
  source                  = "./modules/compute/virtualmachines"
  resource_grp_name       = "${terraform.workspace}-${var.resource_grp_name}"
  resource_grp_location   = var.resource_grp_location
  virtual_machine_details = local.virtual_machine_details
  network_interface_ids   = module.network.network_interface_ids
  depends_on              = [module.network]
}
