rg_module = {
  rg1 = {
    name     = "rg-prod"
    location = "Central India"
  }
}

vnet_module = {
  vnet1 = {
    name                = "vnet-prod"
    location            = "Central India"
    resource_group_name = "rg-prod"
    address_space       = ["10.2.0.0/16"]
  }
}

subnet_module = {
  frontend = {
    name                 = "snet-frontend-prod"
    resource_group_name  = "rg-prod"
    virtual_network_name = "vnet-prod"
    address_prefixes     = ["10.2.1.0/24"]
  }
  backend = {
    name                 = "snet-backend-prod"
    resource_group_name  = "rg-prod"
    virtual_network_name = "vnet-prod"
    address_prefixes     = ["10.2.2.0/24"]
  }
}

pip_module = {
  frontend_pip = {
    name                = "pip-frontend-prod"
    location            = "Central India"
    resource_group_name = "rg-prod"
  }
  backend_pip = {
    name                = "pip-backend-prod"
    location            = "Central India"
    resource_group_name = "rg-prod"
  }
}

vm_module = {
  frontend_vm = {
    pip_name             = "pip-frontend-prod"
    nic_name             = "nic-frontend-prod"
    vm_name              = "vm-frontend-prod"
    location             = "Central India"
    resource_group_name  = "rg-prod"
    virtual_network_name = "vnet-prod"
    subnet_name          = "snet-frontend-prod"
    size                 = "Standard_D2s_v3"
    admin_username       = "azureuser"
  }
  backend_vm = {
    pip_name             = "pip-backend-prod"
    nic_name             = "nic-backend-prod"
    vm_name              = "vm-backend-prod"
    location             = "Central India"
    resource_group_name  = "rg-prod"
    virtual_network_name = "vnet-prod"
    subnet_name          = "snet-backend-prod"
    size                 = "Standard_D2s_v3"
    admin_username       = "azureuser"
  }
}
