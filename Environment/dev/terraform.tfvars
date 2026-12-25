rg_module = {
  rg1 = {
    name     = "rg-dev"
    location = "Central India"
  }
}

vnet_module = {
  vnet1 = {
    name                = "vnet-dev"
    location            = "Central India"
    resource_group_name = "rg-dev"
    address_space       = ["10.0.0.0/16"]
  }
}

subnet_module = {
  frontend = {
    name                 = "snet-frontend-dev"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
  backend = {
    name                 = "snet-backend-dev"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.2.0/24"]
  }
}

pip_module = {
  frontend_pip = {
    name                = "pip-frontend-dev"
    location            = "Central India"
    resource_group_name = "rg-dev"
  }
  backend_pip = {
    name                = "pip-backend-dev"
    location            = "Central India"
    resource_group_name = "rg-dev"
  }
}

vm_module = {
  frontend_vm = {
    pip_name             = "pip-frontend-dev"
    nic_name             = "nic-frontend-dev"
    vm_name              = "vm-frontend-dev"
    location             = "Central India"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"
    subnet_name          = "snet-frontend-dev"
    size                 = "Standard_B2als_v2"
    admin_username       = "azureuser"
  }
  backend_vm = {
    pip_name             = "pip-backend-dev"
    nic_name             = "nic-backend-dev"
    vm_name              = "vm-backend-dev"
    location             = "Central India"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"
    subnet_name          = "snet-backend-dev"
    size                 = "Standard_B2als_v2"
    admin_username       = "azureuser"
    admin_password       = "azureuser@123"
  }
}
