output "vault_external_ip" {
  description = "Vault external IP"
  value       = yandex_compute_instance.vault.network_interface[0].nat_ip_address
}

output "vault_internal_ip" {
  description = "Vault internal IP"
  value       = yandex_compute_instance.vault.network_interface[0].ip_address
}

output "app_external_ip" {
  description = "App external IP"
  value       = yandex_compute_instance.app.network_interface[0].nat_ip_address
}

output "app_internal_ip" {
  description = "App internal IP"
  value       = yandex_compute_instance.app.network_interface[0].ip_address
}

output "monitoring_external_ip" {
  description = "Monitoring external IP"
  value       = yandex_compute_instance.monitoring.network_interface[0].nat_ip_address
}

output "monitoring_internal_ip" {
  description = "Monitoring internal IP"
  value       = yandex_compute_instance.monitoring.network_interface[0].ip_address
}
