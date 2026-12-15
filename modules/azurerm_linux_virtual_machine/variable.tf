variable "linux_vms" {
  type = map(any)
}

variable "admin_ssh_public_key" {
  type      = string
  sensitive = true
}