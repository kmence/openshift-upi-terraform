# Module générique basé sur null_resource pour rester agnostique du provider

locals {
  # Ressources CPU/RAM simulées en fonction du rôle (non exposées en variables)
  cpu = (
    var.role == "master" ? 4 :
    var.role == "worker" ? 4 :
    2
  )

  memory_mb = (
    var.role == "master" ? 16384 :
    var.role == "worker" ? 8192 :
    8192
  )
}

resource "null_resource" "this" {
  count = var.vm_count

  # On stocke les infos utiles dans triggers pour pouvoir les réutiliser en output
  triggers = {
    name     = "${var.cluster_name}-${var.role}-${count.index}"
    hostname = "${var.cluster_name}-${var.role}-${count.index}.${var.base_domain}"
    role     = var.role
    cluster  = var.cluster_name
    ignition = var.ignition

    # IP fictive uniquement pour l'exemple
    ip        = "192.0.2.${count.index + 10}"
    cpu       = local.cpu
    memory_mb = local.memory_mb
  }
}
