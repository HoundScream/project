variable "project_name" {
  description = "Project name"
  type        = string
}

variable "zone" {
  description = "Availability zone"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key"
  type        = string
}

variable "ubuntu_image_id" {
  description = "Ubuntu image ID"
  type        = string
}

variable "app_vm_cores" {
  description = "App VM cores"
  type        = number
}

variable "app_vm_memory" {
  description = "App VM memory"
  type        = number
}

variable "vault_vm_cores" {
  description = "Vault VM cores"
  type        = number
}

variable "vault_vm_memory" {
  description = "Vault VM memory"
  type        = number
}

variable "monitoring_vm_cores" {
  description = "Monitoring VM cores"
  type        = number
}

variable "monitoring_vm_memory" {
  description = "Monitoring VM memory"
  type        = number
}

variable "app_sg_id" {
  description = "App security group ID"
  type        = string
}

variable "vault_sg_id" {
  description = "Vault security group ID"
  type        = string
}

variable "monitoring_sg_id" {
  description = "Monitoring security group ID"
  type        = string
}
