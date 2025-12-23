data "yandex_compute_instance_group" "group" {
  instance_group_id = var.instance_group_id
}

output "yandex_compute_instance_group" {
  value = data.yandex_compute_instance_group.group.instances
}