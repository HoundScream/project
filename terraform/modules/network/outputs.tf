output "network_id" {
  description = "Network ID"
  value       = data.yandex_vpc_network.existing.id
}

output "subnet_id" {
  description = "Subnet ID"
  value       = yandex_vpc_subnet.main.id
}

output "app_sg_id" {
  description = "App security group ID"
  value       = yandex_vpc_security_group.app_sg.id
}

output "vault_sg_id" {
  description = "Vault security group ID"
  value       = yandex_vpc_security_group.vault_sg.id
}

output "monitoring_sg_id" {
  description = "Monitoring security group ID"
  value       = yandex_vpc_security_group.monitoring_sg.id
}

output "db_sg_id" {
  description = "Database security group ID"
  value       = yandex_vpc_security_group.db_sg.id
}
