# Sock Shop Microservices Deployment

Автоматизированное развертывание микросервисного приложения Sock Shop в Yandex Cloud с использованием Terraform, Ansible, HashiCorp Vault и GitLab CI/CD.

---

## Структура проекта
project/
├── terraform/          # Инфраструктура как код (IaC)

├── ansible/            # Конфигурация и деплой

├── .gitlab-ci.yml      # CI/CD pipeline

└── README.md

---

## Terraform - Инфраструктура

### Структура:
terraform/

├── main.tf                    # Основная конфигурация, вызов модулей

├── providers.tf               # Провайдер Yandex Cloud

├── variables.tf               # Входные переменные

├── outputs.tf                 # Выходные данные (IP, IDs)

├── terraform.tfvars           # Значения переменных

└── modules/

├── network/               # VPC, подсети, security groups

│   ├── main.tf

│   ├── variables.tf

│   └── outputs.tf

├── compute/               # Виртуальные машины

│   ├── main.tf

│   ├── variables.tf

│   └── outputs.tf

├── database/              # Managed PostgreSQL

│   ├── main.tf

│   ├── variables.tf

│   └── outputs.tf

└── registry/              # Container Registry

├── main.tf

├── variables.tf

└── outputs.tf

### Создаваемые ресурсы:

- **3 виртуальные машины:**
  - `vault-server` - HashiCorp Vault (управление секретами)
  - `app-server` - Docker Compose приложение
  - `monitoring-server` - Prometheus, Grafana, Loki
- **PostgreSQL кластер** (Managed Database)
- **Yandex Container Registry** (хранение Docker образов)
- **VPC сеть** с подсетями и security groups

---

## Ansible - Конфигурация и деплой

### Структура:
ansible/

├── inventory/

│   ├── hosts.yml              # Список серверов

│   └── group_vars/

│       └── all.yml            # Общие переменные

├── playbooks/

│   ├── 01-prepare.yml         # Базовая настройка серверов

│   ├── 02-docker.yml          # Установка Docker

│   ├── 03-vault.yml           # Настройка Vault

│   ├── 04-app-deploy.yml      # Деплой приложения

│   ├── 05-monitoring.yml      # Настройка мониторинга

│   └── site.yml               # Запуск всех плейбуков

├── roles/

│   ├── common/                # Базовые пакеты

│   ├── docker/                # Установка Docker

│   ├── vault/                 # Установка Vault

│   ├── app/                   # Деплой приложения

│   └── monitoring/            # Prometheus + Grafana + Loki

└── ansible.cfg                # Конфигурация Ansible

### Назначение playbooks:

| Playbook | Назначение |
|----------|------------|
| `01-prepare.yml` | Обновление пакетов, установка базовых утилит (curl, jq, vim) |
| `02-docker.yml` | Установка Docker, Docker Compose, настройка для метрик |
| `03-vault.yml` | Установка и запуск HashiCorp Vault для управления секретами |
| `04-app-deploy.yml` | Деплой Sock Shop: получение секретов из Vault, pull образов, запуск контейнеров |
| `05-monitoring.yml` | Развертывание стека мониторинга: Prometheus, Grafana, Loki, Node Exporter, cAdvisor |
| `site.yml` | Последовательный запуск всех плейбуков |

---

## GitLab CI/CD

### Pipeline:
build_and_push  →  deploy (manual)

### Этапы:

1. **build_and_push:**
   - Получение credentials из Vault
   - Сборка Docker образов микросервисов
   - Push в Yandex Container Registry с тегом `${CI_COMMIT_SHORT_SHA}`

2. **deploy:**
   - Запускается вручную (кнопка в GitLab)
   - Ansible подключается к серверу
   - Получает секреты из Vault
   - Скачивает новые образы из registry
   - Перезапускает приложение

---

## Доступ к сервисам

| Сервис | URL |
|--------|-----|
| **Приложение (Sock Shop)** | http://51.250.86.222 | 
| **Vault UI** | http://89.169.143.2:8200 | 
| **Grafana** | http://51.250.68.215:3000 | 
| **Prometheus** | http://51.250.68.215:9090 | 
| **Alertmanager** | http://51.250.68.215:9093 | 

---

