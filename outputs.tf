########################
# Bootstrap
########################

output "bootstrap_names" {
  description = "Noms des noeuds bootstrap"
  value       = module.bootstrap.names
}

output "bootstrap_ips" {
  description = "Adresses IP fictives des noeuds bootstrap"
  value       = module.bootstrap.ips
}

########################
# Masters
########################

output "master_names" {
  description = "Noms des noeuds masters"
  value       = module.masters.names
}

output "master_ips" {
  description = "Adresses IP fictives des noeuds masters"
  value       = module.masters.ips
}

########################
# Workers
########################

output "worker_names" {
  description = "Noms des noeuds workers"
  value       = module.workers.names
}

output "worker_ips" {
  description = "Adresses IP fictives des noeuds workers"
  value       = module.workers.ips
}
