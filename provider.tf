# Указываем требуемого провайдера и его версию
terraform {
    required_providers {
    proxmox = {
# Используем современный провайдер bpg/proxmox
      source = "bpg/proxmox"
# Фиксируем версию для стабильности
      version = "0.100.0"
    }
  }
}
# Конфигурация провайдера Proxmox
provider "proxmox" {
# URL API Proxmox
  endpoint = "https://192.168.0.153:8006/"
  
# Токен доступа
  api_token = var.proxmox_api_token
# Отключаем проверку SSL-сертификата (для тестовой среды)
  insecure = true   # соответствует pm_tls_insecure
}
