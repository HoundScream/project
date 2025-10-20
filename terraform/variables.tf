variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Cloud Folder ID"
  type        = string
}

variable "zone" {
  description = "Yandex Cloud Zone"
  type        = string
  default     = "ru-central1-a"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "sockshop"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "ubuntu_image_id" {
  description = "Ubuntu 22.04 LTS image ID"
  type        = string
  default     = "fd8kdq6d0p8sij7h5qe3"
}

variable "db_username" {
  description = "PostgreSQL username"
  type        = string
  default     = "sockshop_user"
}

variable "db_password" {
  description = "PostgreSQL password"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "PostgreSQL database name"
  type        = string
  default     = "sockshop"
}

variable "app_vm_cores" {
  description = "Number of CPU cores for app VM"
  type        = number
  default     = 4
}

variable "app_vm_memory" {
  description = "Memory size for app VM (GB)"
  type        = number
  default     = 8
}

variable "vault_vm_cores" {
  description = "Number of CPU cores for Vault VM"
  type        = number
  default     = 2
}

variable "vault_vm_memory" {
  description = "Memory size for Vault VM (GB)"
  type        = number
  default     = 4
}

variable "monitoring_vm_cores" {
  description = "Number of CPU cores for monitoring VM"
  type        = number
  default     = 2
}

variable "monitoring_vm_memory" {
  description = "Memory size for monitoring VM (GB)"
  type        = number
  default     = 8
}
