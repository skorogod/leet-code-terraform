module "service_account" {
  service_account_name = "leet-code-develop"
  source = "../../modules/k8s/service_account"
  folder_id = var.folder_id
}

module "my_network" {
  source = "../../modules/network"
  cloud_id = var.cloud_id
  folder_id = var.folder_id
  zone = var.zone
}

module "zonal_cluster" {
  source = "../../modules/k8s/cluster"
  subnet_id = module.my_network.subnet_id
  service_account_id = module.service_account.service_account_id
  folder_id = var.folder_id
  network_id = module.my_network.network_id
  providers = {
    yandex = yandex
  }
}

module "my_node_group_a" {
  source = "../../modules/k8s/node_group"
  node_group_name = "node-group-a"
  cluster_id = module.zonal_cluster.cluster_id
  subnet_id = module.my_network.subnet_id
}

# data "yandex_compute_instance_group" "group" {
#   instance_group_id = module.my_node_group_a.instance_group_id
# }

# output "test" {
#   value = data.yandex_compute_instance_group.group.instances
# }


module "nodes_target_group" {
  folder_id = var.folder_id
  target_group_name = "target-group-a"
  instance_group_id = module.my_node_group_a.instance_group_id
  source = "../../modules/k8s/target_group"
  zone = var.zone
}

module "yandex_lb_network_load_balancer" {
  source = "../../modules/k8s/load_balancer"
  target_group_id = module.nodes_target_group.target_group_id
  folder_id = var.folder_id
  name = "terraform-test-load-balancer"
}