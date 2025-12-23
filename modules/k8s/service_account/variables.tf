variable "service_account_name" {
  description = "Name of service account"
  type = string
  default = null
}

variable "kms_provider_key_name" {
  description = "KMS key name."
  type = string
  default = null
}

variable "folder_id" {
  description = "ID of folder"
  type = string
  
}