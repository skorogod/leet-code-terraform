generate "backend" {
  path      = "backend.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
    terraform {
        backend "http" {
            address        = "https://gitlab.skorogod.ru/api/v4/projects/5/terraform/state/${basename(path_relative_to_include())}"
            lock_address   = "https://gitlab.skorogod.ru/api/v4/projects/5/terraform/state/${basename(path_relative_to_include())}/lock"
            unlock_address = "https://gitlab.skorogod.ru/api/v4/projects/5/terraform/state/${basename(path_relative_to_include())}/lock"
            username="skorogo123"
            password = "${get_env("TF_VAR_GITLAB_ACCESS_TOKEN", "")}"
            lock_method="POST"
            unlock_method="DELETE"
            retry_wait_min="5"
        }

        required_providers {
            yandex = {
                source = "yandex-cloud/yandex"
            }
        }

        required_version = ">= 0.13"
    }
    EOF
}    

# Настройка провайдера Yandex
generate "provider" {
    path = "provider.tf"
    if_exists = "overwrite_terragrunt"
    contents = <<EOF
    provider "yandex" {
        # Токен доступа Yandex.Cloud
        zone = var.zone
        service_account_key_file = var.service_account_file_path
    }
    EOF
}
