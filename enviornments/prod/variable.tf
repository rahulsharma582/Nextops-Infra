variable "resource_groups" {
  type = map(any)
}

variable "vnets" {
  type = map(any)
}

variable "subnets" {
  type = map(any)
}

variable "linux_vms" {
  type = map(any)
}

variable "admin_ssh_public_key" {
  type      = string
  sensitive = true
}

variable "acr" {}

