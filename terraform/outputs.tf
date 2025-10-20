output "vault_external_ip" {
  description = "Vault server external IP"
  value       = module.compute.vault_external_ip
}

output "vault_internal_ip" {
  description = "Vault server internal IP"
  value       = module.compute.vault_internal_ip
}

output "app_external_ip" {
  description = "App server external IP"
  value       = module.compute.app_external_ip
}

output "app_internal_ip" {
  description = "App server internal IP"
  value       = module.compute.app_internal_ip
}

output "monitoring_external_ip" {
  description = "Monitoring server external IP"
  value       = module.compute.monitoring_external_ip
}

output "monitoring_internal_ip" {
  description = "Monitoring server internal IP"
  value       = module.compute.monitoring_internal_ip
}

output "registry_id" {
  description = "Container Registry ID"
  value       = module.registry.registry_id
}

output "db_host" {
  description = "PostgreSQL host FQDN"
  value       = module.database.db_host
}

output "db_port" {
  description = "PostgreSQL port"
  value       = 5432
}

output "db_name" {
  description = "PostgreSQL database name"
  value       = var.db_name
}

output "db_username" {
  description = "PostgreSQL username"
  value       = var.db_username
  sensitive   = true
}

output "network_id" {
  description = "VPC Network ID"
  value       = module.network.network_id
}

output "subnet_id" {
  description = "Subnet ID"
  value       = module.network.subnet_id
}

output "access_info" {
  description = "Access information"
  value = {
    vault_ui        = "http://${module.compute.vault_external_ip}:8200"
    app_url         = "http://${module.compute.app_external_ip}"
    grafana_ui      = "http://${module.compute.monitoring_external_ip}:3000"
    prometheus_ui   = "http://${module.compute.monitoring_external_ip}:9090"
    alertmanager_ui = "http://${module.compute.monitoring_external_ip}:9093"
  }
}
