
module "resource-group" {
  source                = "./modules/general/resourcegroup"
  resource_grp_name     = var.resource_grp_name
  resource_grp_location = var.resource_grp_location
}

module "network" {
  source                       = "./modules/networking/vnet"
  for_each                     = var.environment
  resource_grp_name            = var.resource_grp_name
  resource_grp_location        = var.resource_grp_location
  vnet_name                    = each.value.virtual_network_name
  vnet_address_prefix          = each.value.virtual_network_address_prefix
  vnet_subnet_count            = each.value.subnet_count
  network-interfaces-count     = each.value.network_interfaces_count
  public-ip-count              = each.value.public_ip_count
  network_security_group_rules = var.network_security_group_rules
  resource_prefix              = each.key
  depends_on                   = [module.resource-group] #imp
}


module "virtual-machine" {
  source                         = "./modules/compute/virtualmachines"
  for_each                       = var.environment
  resource_grp_name              = module.resource-group.resource_group_name
  resource_grp_location          = module.resource-group.resource_group_location
  virtual_machine_count          = each.value.virtual_machine_count
  virtual_network_interfaces_ids = module.network[each.key].virtual_network_interfaces_ids
  virtual_machines_ip_addresses  = module.network[each.key].public_ip_addresses
  resource_prefix                = each.key
  depends_on                     = [module.network]
}

module "virtual-network-peering" {
  source                           = "./modules/networking/vnetpeering"
  for_each                         = var.virtual_network_peering
  resource_grp_name                = module.resource-group.resource_group_name
  source_virtual_network_name      = each.key
  destination_virtual_network_name = each.value.destination_virtual_network_name
  destination_virtual_network_id   = module.network[each.value.virtual_network_key].virtual_network_id
  depends_on                       = [module.network]
}


