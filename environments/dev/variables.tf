variable "rg_name" {
  type = map(any)
}

variable "virtual_networks" {
  type = map(any)
}

variable "subnets" {
  type = map(any)
}

variable "vms" {
  type = map(any)
}

variable "vm_admin_password" {
  type      = string
  sensitive = true
}