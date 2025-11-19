variable "role" {
  description = "Rôle du pool de noeuds (bootstrap, master, worker)"
  type        = string
}

variable "cluster_name" {
  description = "Nom du cluster"
  type        = string
}

variable "base_domain" {
  description = "Domaine de base (ex: figpom.io)"
  type        = string
}

variable "vm_count" {
  description = "Nombre de VMs dans ce pool"
  type        = number
}

variable "ignition" {
  description = "Contenu ou chemin du fichier Ignition pour ce rôle"
  type        = string
}
