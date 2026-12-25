variable "rg_module" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnet_module" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}

variable "subnet_module" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "pip_module" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}

variable "vm_module" {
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
