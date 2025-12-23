output "subnet_id" {
  value = yandex_vpc_subnet.mysubnet-a.id
}

output "network_id" {
  value = yandex_vpc_network.my_network.id
}