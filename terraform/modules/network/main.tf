terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.100"
    }
  }
}

data "yandex_vpc_network" "existing" {
  name = "vpc-dev"
}

resource "yandex_vpc_subnet" "main" {
  name           = "${var.project_name}-subnet"
  zone           = "ru-central1-a"
  network_id     = data.yandex_vpc_network.existing.id
  v4_cidr_blocks = ["10.0.2.0/24"]
}

resource "yandex_vpc_security_group" "app_sg" {
  name       = "${var.project_name}-app-sg"
  network_id = data.yandex_vpc_network.existing.id

  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "SSH"
  }

  ingress {
    protocol       = "TCP"
    port           = 80
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "HTTP"
  }

  ingress {
    protocol       = "TCP"
    port           = 443
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "HTTPS"
  }

  ingress {
    protocol       = "TCP"
    port           = 9100
    v4_cidr_blocks = ["10.0.0.0/8"]
    description    = "Node Exporter"
  }

  ingress {
    protocol       = "TCP"
    port           = 8080
    v4_cidr_blocks = ["10.0.0.0/8"]
    description    = "cAdvisor"
  }

  ingress {
    protocol       = "TCP"
    port           = 9323
    v4_cidr_blocks = ["10.0.0.0/8"]
    description    = "Docker metrics"
  }

  ingress {
    protocol       = "TCP"
    port           = 2375
    v4_cidr_blocks = ["10.0.0.0/8"]
    description    = "Docker API"
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "vault_sg" {
  name       = "${var.project_name}-vault-sg"
  network_id = data.yandex_vpc_network.existing.id

  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "SSH"
  }

  ingress {
    protocol       = "TCP"
    port           = 8200
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "Vault API"
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "monitoring_sg" {
  name       = "${var.project_name}-monitoring-sg"
  network_id = data.yandex_vpc_network.existing.id

  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "SSH"
  }

  ingress {
    protocol       = "TCP"
    port           = 3000
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "Grafana"
  }

  ingress {
    protocol       = "TCP"
    port           = 9090
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "Prometheus"
  }

  ingress {
    protocol       = "TCP"
    port           = 9093
    v4_cidr_blocks = ["0.0.0.0/0"]
    description    = "Alertmanager"
  }

  ingress {
    protocol       = "TCP"
    port           = 3100
    v4_cidr_blocks = ["10.0.0.0/8"]
    description    = "Loki"
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "yandex_vpc_security_group" "db_sg" {
  name       = "${var.project_name}-db-sg"
  network_id = data.yandex_vpc_network.existing.id

  ingress {
    protocol       = "TCP"
    port           = 5432
    v4_cidr_blocks = ["10.0.0.0/8"]
    description    = "PostgreSQL"
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}
