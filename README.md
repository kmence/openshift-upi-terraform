# Terraform OpenShift UPI (exécutable avec hashicorp/null)

## 🎯 Objectif
Déployer la structure d'un cluster **OpenShift UPI** via Terraform avec 3 types de noeuds :

- **Bootstrap**
- **Masters**
- **Workers**

Variables :

- `cluster_name`
- `base_domain`
- `masters_count`
- `workers_count`
- `bootstrap_ignition`
- `master_ignition`
- `worker_ignition`

Le module interne utilise `null_resource` (provider `hashicorp/null`) pour rester
agnostique du provider tout en permettant d'exécuter `terraform init/plan/apply`
sans infra réelle.

## 📁 Structure du projet

```
.
├── main.tf
├── variables.tf
├── outputs.tf
└── modules/
    └── node_pool/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```

## ▶️ Exemple d’utilisation (`terraform.tfvars`)

```hcl
cluster_name = "ocp-lab"
base_domain  = "figpom.io"

masters_count = 3
workers_count = 2

bootstrap_ignition = file("ignition/bootstrap.ign")
master_ignition    = file("ignition/master.ign")
worker_ignition    = file("ignition/worker.ign")
```

## 🚀 Commandes de base

```bash
terraform init
terraform plan
terraform apply
```

## 📤 Outputs disponibles

- `bootstrap_names`, `bootstrap_ips`
- `master_names`, `master_ips`
- `worker_names`, `worker_ips`
