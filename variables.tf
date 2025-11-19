########################
# Variables requises
########################

variable "cluster_name" {
  description = "Nom du cluster OpenShift (ex: ocp-lab)"
  type        = string
  default     = "ocp-lab"
}

variable "base_domain" {
  description = "Domaine de base du cluster (ex: figpom.io)"
  type        = string
  default     = "figpom.io"
}

variable "masters_count" {
  description = "Nombre de noeuds master"
  type        = number
  default     = 3
}

variable "workers_count" {
  description = "Nombre de noeuds worker"
  type        = number
  default     = 4
}

variable "bootstrap_ignition" {
  description = "Contenu ou chemin du fichier Ignition pour le nœud bootstrap"
  type        = string
  default     = ""
}

variable "master_ignition" {
  description = "Contenu ou chemin du fichier Ignition pour les masters"
  type        = string
  default     = ""
}

variable "worker_ignition" {
  description = "Contenu ou chemin du fichier Ignition pour les workers"
  type        = string
  default     = ""
}
