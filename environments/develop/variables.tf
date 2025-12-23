variable "cloud_id" {
  description = "The cloud ID"
  type        = string
  default = "b1g0f4gjllqqhtlk61qt"
}

variable "service_account_file_path" {
  description = "Path to service account file"
  type = string
  default = "~/key.json"
}

variable "zone" {
  description = "Zone"
  type = string
  default = "ru-central1-a"
}

variable "folder_id" {
  description = "ID of folder"
  type = string
  default = "b1g91ajvvnpraife80eo"
}