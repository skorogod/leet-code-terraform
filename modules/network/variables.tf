variable "cloud_id" {
  description = "The cloud ID"
  type        = string
}
variable "folder_id" {
  description = "The folder ID"
  type        = string
}
variable "default_zone" {
  description = "The default zone"
  type        = string
  default     = "ru-cenral1-a"
}

#=========== network ==============
variable "network_name" {
  description = "The name of main network"
  type        = string
  default = "leetcode-main"
}

variable "zone" {
  description = "zone of network"
  type = string
}