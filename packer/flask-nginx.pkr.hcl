packer {
  required_plugins {
    yandex = {
      version = ">= 1.1.2"
      source  = "github.com/hashicorp/yandex"
    }
    ansible = {
      version = ">= 1.0.0"
      source  = "github.com/hashicorp/ansible"
    }
  }
}

variable "folder_id" { type = string }
variable "subnet_id" { type = string }
variable "zone" { default = "ru-central1-d" }
variable "key_file" { type = string }

source "yandex" "flask-nginx" {
  folder_id                = var.folder_id
  subnet_id                = var.subnet_id
  zone                     = var.zone
  service_account_key_file = var.key_file
  source_image_family      = "ubuntu-2204-lts"
  image_name               = "flask-nginx-{{timestamp}}"
  image_family             = "flask-nginx"
  ssh_username             = "ubuntu"
  platform_id              = "standard-v3"
  use_ipv4_nat             = true
  disk_type                = "network-hdd"
}

build {
  sources = ["source.yandex.flask-nginx"]

  provisioner "ansible" {
    playbook_file = "../ansible/provision-image.yml"
    extra_arguments = [
      "--become-method=sudo",
      "--become-user=root",
      "-e", "ansible_remote_tmp=/tmp/.ansible/tmp"
    ]
    ansible_env_vars = ["ANSIBLE_HOST_KEY_CHECKING=False"]
  }
}