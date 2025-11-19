output "names" {
  description = "Liste des FQDN des VMs de ce pool"
  value       = [for r in null_resource.this : r.triggers.hostname]
}

output "ips" {
  description = "Liste des adresses IP fictives des VMs de ce pool"
  value       = [for r in null_resource.this : r.triggers.ip]
}
