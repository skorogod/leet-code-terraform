variable "cloud_id" {
  description = "The cloud id"
  type = string
  default = "b1g0f4gjllqqhtlk61qt"
}

variable "folder_id" {
  description = "The folder id"
  type = string
  default = "b1g91ajvvnpraife80eo"
}

variable "default_zone" {
  description = "The default zone"
  type = string
  default = "ru-central-a"
}

#=========== cluster ==============
variable "cluster_name" {
  description = "Name of a specific Kubernetes cluster."
  type        = string
  default     = "LC-cluster"
}

variable "network_policy_provider" {
  description = "Network policy provider for the cluster. Possible values: CALICO."
  type = string
  default = "CALICO"
}

variable "master_version" {
  description = "Version of Kubernetes that will be used for master."
  type = string
  default = "1.29"
}

variable "master_zone" {
  description = "Name of region where cluster will be created. Required for regional cluster, not used for zonal cluster."
  type = string
  default = "ru-central1-a"
}

variable "cluster_ipv4_range" {
  description = "IP for worker nodes"
  type = string
  default = "10.0.0.0/16"
}

variable "service_ipv4_range" {
  description = "IP for services"
  type = string
  default = "192.168.0.0/16"
}

variable "subnet_id" {
  description = "id of subnet"
  type=string
}

variable "service_account_id" {
  description = "id of service account"
  type = string
}

variable "network_id" {
  description = "id of network"
  type = string
  
}