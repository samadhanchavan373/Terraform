module "resource-group" {
  source        = "./modules/general/resourcegroup"
  resource_grps = var.resource_grps
}

module "networking" {
  source                       = "./modules/networking/vnet"
  subnet_details               = local.subnet_details
  virtual_network_details      = local.virtual_network_details
  network_security_group_rules = local.network_security_group_rules
  depends_on                   = [module.resource-group]
}

module "monitoring" {
  source                  = "./modules/monitoring"
  log-analytics-workspace = var.log-analytics-workspace
  depends_on              = [module.resource-group]
}

module "storage" {
  source          = "./modules/storage/azurestorage"
  storage-account = var.storage-account
  depends_on      = [module.resource-group]
}

module "sqldatabase" {
  source           = "./modules/storage/sqldatabase"
  database_details = local.database_server_details
  depends_on       = [module.storage]
}

module "security" {
  source     = "./modules/security"
  keyvaults  = var.keyvaults
  policies   = var.policies
  depends_on = [module.resource-group]
}
