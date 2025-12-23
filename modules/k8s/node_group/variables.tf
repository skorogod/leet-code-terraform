variable "cluster_id" {
  description = "ID of cluster"
  type = string
}

variable node_group_name {
    description = "Nafe of group node"
    type = string
}

variable "worker_zone" {
  description = "Zone of workers"
  type = string
  default = "ru-central1-a"
}

variable "subnet_id" {
  description = "ID of Subnet"
  type = string
}