output "db_host" {
  description = "Database host FQDN"
  value       = yandex_mdb_postgresql_cluster.main.host[0].fqdn
}

output "db_cluster_id" {
  description = "Database cluster ID"
  value       = yandex_mdb_postgresql_cluster.main.id
}
