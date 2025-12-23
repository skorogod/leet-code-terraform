terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

resource "yandex_lb_network_load_balancer" "my_load_balancer" {
  name = var.name
  
  folder_id = var.folder_id

  attached_target_group {
    target_group_id = var.target_group_id

    healthcheck {
      name = "http"
      http_options {
        port = 8080
        path = "/ping"
      }
    }
  }
}