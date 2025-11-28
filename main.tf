module "api_enablement" {
  source       = "./modules/api_enablement"
  gcp_project  = var.gcp_project
}

resource "time_sleep" "wait_for_api" {
  depends_on = [module.api_enablement]
  create_duration = "60s" # ajuste o tempo conforme necessário
}

module "vpc" {
  depends_on   = [time_sleep.wait_for_api]
  source       = "./modules/vpc"
  vpc_name     = var.vpc_name
  subnet_name  = var.subnet_name
  region       = var.region
  gcp_project  = var.gcp_project
}

module "gke" {
  depends_on      = [module.vpc]
  source          = "./modules/gke"
  gke_cluster_name = var.gke_cluster_name
  node_pool_name  = var.node_pool_name
  machine_type    = var.machine_type
  disk_size       = var.disk_size
  node_count      = var.node_count
  vpc_name        = module.vpc.vpc_name
  subnet_name     = module.vpc.subnet_name
  region          = var.region
  gcp_project     = var.gcp_project
}

module "alloydb" {
  source = "./modules/alloydb"
  count  = var.enable_alloydb ? 1 : 0

  gcp_project       = var.gcp_project
  region            = var.region
  network_self_link = module.vpc.network_self_link
  vpc_name          = var.vpc_name
  cluster_alloy_id  = var.cluster_alloy_id
  cluster_alloy_cpu = var.cluster_alloy_cpu
  alloydb_password  = var.alloydb_password
}
