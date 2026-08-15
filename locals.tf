locals {
  virtual_network_details = (flatten([
    for virtualnetwork_key, virtualnetwork in var.environment :
    {
      virtual_network_name          = virtualnetwork_key
      virtual_network_address_space = virtualnetwork.virtual_network_address_space
      resource_group_name = virtualnetwork.resource_group_name
      location = virtualnetwork.location
    }
  ]))

  subnet_details = (flatten([
    for virtualnetwork_key, virtualnetwork in var.environment : [
      for subnet_key, subnet in virtualnetwork.subnets : {
        subnet_name           = subnet_key
        virtual_network_name  = virtualnetwork_key
        subnet_address_prefix = subnet.subnet_address_prefix
        resource_group_name = virtualnetwork.resource_group_name
      }
    ]
  ]))

 network_security_group_rules = (flatten([
  for virtualnetwork_key, virtualnetwork in var.environment : [
    for subnet_key, subnet in virtualnetwork.subnets : 
      {
        virtual_network_name = virtualnetwork_key
        subnet_name = subnet_key
        resource_group_name = virtualnetwork.resource_group_name
        location = virtualnetwork.location
        network_security_group_rules = subnet.network_security_group_rules
      }
  ]
 ]))


 database_server_details = (flatten([
  for database_server_key, database_server in var.dbapp-environment.production.server :
  [
    for database_key, database in database_server.database :
    {
      server_name = database_server_key
      database_name = database_key
      resource_group_name = database_server.resource_group_name
      location = database_server.location
      sku = database.sku
    }
 ]]))
}