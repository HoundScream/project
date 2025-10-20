module "network" {
  source       = "./modules/network"
  project_name = var.project_name
}

module "compute" {
  source              = "./modules/compute"
  project_name        = var.project_name
  zone                = var.zone
  subnet_id           = module.network.subnet_id
  ssh_public_key_path = var.ssh_public_key_path
  ubuntu_image_id     = var.ubuntu_image_id
  app_vm_cores        = var.app_vm_cores
  app_vm_memory       = var.app_vm_memory
  vault_vm_cores      = var.vault_vm_cores
  vault_vm_memory     = var.vault_vm_memory
  monitoring_vm_cores = var.monitoring_vm_cores
  monitoring_vm_memory = var.monitoring_vm_memory
  app_sg_id           = module.network.app_sg_id
  vault_sg_id         = module.network.vault_sg_id
  monitoring_sg_id    = module.network.monitoring_sg_id
}

module "database" {
  source       = "./modules/database"
  project_name = var.project_name
  zone         = var.zone
  network_id   = module.network.network_id
  subnet_id    = module.network.subnet_id
  db_sg_id     = module.network.db_sg_id
  db_username  = var.db_username
  db_password  = var.db_password
  db_name      = var.db_name
}

module "registry" {
  source    = "./modules/registry"
  project_name = var.project_name
  folder_id = var.folder_id
}
