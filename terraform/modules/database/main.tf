terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.100"
    }
  }
}

resource "yandex_mdb_postgresql_cluster" "main" {
  name        = "${var.project_name}-postgres"
  environment = "PRODUCTION"
  network_id  = var.network_id

  config {
    version = "14"
    resources {
      resource_preset_id = "s2.micro"
      disk_type_id       = "network-ssd"
      disk_size          = 20
    }
  }

  host {
    zone             = var.zone
    subnet_id        = var.subnet_id
    assign_public_ip = false
  }

  security_group_ids = [var.db_sg_id]
}

resource "yandex_mdb_postgresql_user" "main" {
  cluster_id = yandex_mdb_postgresql_cluster.main.id
  name       = var.db_username
  password   = var.db_password
  conn_limit = 50
}

resource "yandex_mdb_postgresql_database" "main" {
  cluster_id = yandex_mdb_postgresql_cluster.main.id
  name       = var.db_name
  owner      = yandex_mdb_postgresql_user.main.name
  
  depends_on = [yandex_mdb_postgresql_user.main]
}
