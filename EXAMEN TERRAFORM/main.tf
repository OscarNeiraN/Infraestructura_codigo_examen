module "network" {
  source         = "./modules/network"
  vpc_cidr       = var.vpc_cidr
  project_name   = var.project_name
  subnets_config = var.subnets_config
}

module "compute" {
  source           = "./modules/compute"
  vpc_id           = module.network.vpc_id
  subnet_map_ids   = module.network.subnet_ids
  instances_config = var.instances_config
}

module "database" {
  source            = "./modules/database"
  db_config         = var.db_config
  subnet_ids        = values(module.network.subnet_ids)
  security_group_id = module.compute.security_group_id
}