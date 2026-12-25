variable "vm_child" {
  type = map(object({
    pip_name             = string
    nic_name             = string
    vm_name              = string
    location             = string
    resource_group_name  = string
    virtual_network_name = string
    subnet_name          = string
    size                 = string
    admin_username       = string
  }))
}

variable "vm_admin_password" {
  type      = string
  sensitive = true
}
