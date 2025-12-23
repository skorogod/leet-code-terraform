terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

resource "yandex_vpc_network" "my_network" {
  name = var.network_name
  folder_id = var.folder_id
}

resource "yandex_vpc_subnet" "mysubnet-a" {
  v4_cidr_blocks = ["10.5.0.0/16"]
  folder_id      = var.folder_id
  zone           = var.zone
  network_id     = yandex_vpc_network.my_network.id
}