terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

resource "yandex_lb_target_group" "nodes_target_group" {
  name      = var.target_group_name
  folder_id = var.folder_id
  
  dynamic "target" {
    for_each = data.yandex_compute_instance_group.group.instances
    content {  
      subnet_id = "${target.value.network_interface.0.subnet_id}"
      address   = "${target.value.network_interface.0.ip_address}"
    }
  }
  
}