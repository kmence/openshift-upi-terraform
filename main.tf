terraform {
  required_version = ">= 1.5.0"

  required_providers {
    null = {
      source  = "hashicorp/null"
      version = ">= 3.0.0"
    }
  }
}

provider "null" {}

# Pool bootstrap (1 VM)
module "bootstrap" {
  source = "./modules/node_pool"

  role         = "bootstrap"
  cluster_name = var.cluster_name
  base_domain  = var.base_domain

  vm_count = 1
  ignition = var.bootstrap_ignition
}

# Pool masters
module "masters" {
  source = "./modules/node_pool"

  role         = "master"
  cluster_name = var.cluster_name
  base_domain  = var.base_domain

  vm_count = var.masters_count
  ignition = var.master_ignition
}

# Pool workers
module "workers" {
  source = "./modules/node_pool"

  role         = "worker"
  cluster_name = var.cluster_name
  base_domain  = var.base_domain

  vm_count = var.workers_count
  ignition = var.worker_ignition
}
