variable "folder_id" {
  description = "Yandex Cloud folder ID"
  type        = string
}

variable "network_name" {
  description = "VPC network name"
  type        = string
  default     = "netology-15-2"
}

variable "public_subnets" {
  description = "Public subnets by availability zone"
  type        = map(string)

  default = {
    "ru-central1-a" = "192.168.10.0/24"
    "ru-central1-d" = "192.168.11.0/24"
    "ru-central1-e" = "192.168.12.0/24"
  }
}

variable "lamp_image_id" {
  description = "LAMP image ID"
  type        = string
  default     = "fd827b91d99psvq5fjit"
}

variable "instance_count" {
  description = "Number of virtual machines"
  type        = number
  default     = 3
}

variable "ssh_user" {
  type    = string
  default = "ubuntu"
}

variable "ssh_public_key_path" {
  type    = string
  default = "~/.ssh/id_ed25519.pub"
}
