terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.100"
    }
  }
}

resource "yandex_container_registry" "main" {
  name      = "${var.project_name}-registry"
  folder_id = var.folder_id
}


