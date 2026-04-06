variable "proxmox_api_token" {
  description = "API токен Proxmox в формате USER@REALM!TOKENID=UUID"
  type        = string
  sensitive   = true
}

variable "ssh_key" {
  description = "Публичный SSH-ключ для доступа к ВМ"
  type        = string
}

variable "endpoint" {
  description = "URL API Proxmox"
  type        = string
}

variable "node_name" {
  description = "Имя ноды Proxmox"
  type        = string
}

# Если вы также используете их в main.tf:
variable "ssh_username" {
  description = "Имя пользователя для SSH"
  type        = string
  default     = "root"
}

variable "root_password" {
  description = "Пароль root (если нужен)"
  type        = string
  sensitive   = true
}
