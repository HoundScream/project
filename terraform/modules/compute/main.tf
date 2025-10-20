terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = "~> 0.100"
    }
  }
}

resource "yandex_compute_instance" "vault" {
  name        = "${var.project_name}-vault"
  platform_id = "standard-v2"
  zone        = var.zone

  resources {
    cores  = var.vault_vm_cores
    memory = var.vault_vm_memory
  }

  boot_disk {
    initialize_params {
      image_id = var.ubuntu_image_id
      size     = 20
      type     = "network-ssd"
    }
  }

  network_interface {
    subnet_id          = var.subnet_id
    nat                = true
    security_group_ids = [var.vault_sg_id]
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_public_key_path)}"
  }

  scheduling_policy {
    preemptible = false
  }
}

resource "yandex_compute_instance" "app" {
  name        = "${var.project_name}-app"
  platform_id = "standard-v2"
  zone        = var.zone

  resources {
    cores  = var.app_vm_cores
    memory = var.app_vm_memory
  }

  boot_disk {
    initialize_params {
      image_id = var.ubuntu_image_id
      size     = 50
      type     = "network-ssd"
    }
  }

  network_interface {
    subnet_id          = var.subnet_id
    nat                = true
    security_group_ids = [var.app_sg_id]
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_public_key_path)}"
  }

  scheduling_policy {
    preemptible = false
  }
}

resource "yandex_compute_instance" "monitoring" {
  name        = "${var.project_name}-monitoring"
  platform_id = "standard-v2"
  zone        = var.zone

  resources {
    cores  = var.monitoring_vm_cores
    memory = var.monitoring_vm_memory
  }

  boot_disk {
    initialize_params {
      image_id = var.ubuntu_image_id
      size     = 40
      type     = "network-ssd"
    }
  }

  network_interface {
    subnet_id          = var.subnet_id
    nat                = true
    security_group_ids = [var.monitoring_sg_id]
  }

  metadata = {
    ssh-keys = "ubuntu:${file(var.ssh_public_key_path)}"
  }

  scheduling_policy {
    preemptible = false
  }
}
