# Ресурс виртуальной машины в Proxmox
resource "proxmox_virtual_environment_vm" "testvm" {
# Имя ВМ
  name        = "terraform-vm"
# Целевая нода Proxmox
  node_name   = "devops"
# Уникальный идентификатор ВМ
  vm_id       = 200
# Клонирование из существующего шаблона
  clone {
# ID шаблона (Ubuntu-24.04)
    vm_id = 9000
  }
# Настройки процессора
  cpu {
    cores = 2
  }
# Настройки памяти
  memory {
    dedicated = 2048
  }
# Включение QEMU Guest Agent (для корректного завершения и мониторинга)
  agent {
    enabled = true
  }
# Отключение KVM
#  kvm_arguments = "-no-kvm"
# Тип гостевой ОС
  operating_system {
    type = "l26"
  }
# Настройки инициализации (cloud-init)
  initialization {
    datastore_id = "local-lvm"                 
# Учётная запись пользователя
    user_account {
      username = "shamkhal"
      password = "shamkhal"
      keys     = [trimspace(var.ssh_key)]
    }
# Сетевые настройки
    ip_config {
      ipv4 {
        address = "192.168.0.155/24"
        gateway = "192.168.0.1"
      }
    }
  }
# Блок disk удалён, чтобы избежать конфликта с диском из шаблона.
# Диск клонируется вместе с шаблоном, дополнительные диски можно добавить при необходимости.
  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }
}
