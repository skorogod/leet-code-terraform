terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

# Создание кластера
resource "yandex_kubernetes_cluster" "zonal_cluster" {
  name        = "kuber-terraform"
  description = "cluster for terraform testing"

  network_id = var.network_id

  cluster_ipv4_range = var.cluster_ipv4_range
  
  service_ipv4_range = var.service_ipv4_range

  folder_id = var.folder_id

  master {
    version = "1.29"
    zonal {
      zone      = var.master_zone
      subnet_id = var.subnet_id
    }

    public_ip = true

    maintenance_policy {
      auto_upgrade = false
    }
    
    master_logging {
      enabled = true
      folder_id = var.folder_id
      kube_apiserver_enabled = true
      cluster_autoscaler_enabled = false
      events_enabled = true
      audit_enabled = true
    }
  }

  service_account_id      = var.service_account_id
  node_service_account_id = var.service_account_id

  release_channel = "STABLE"
  network_policy_provider = "CALICO"
}