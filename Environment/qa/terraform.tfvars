rg_module = {
  rg1 = {
    name     = "rg-qa"
    location = "Central India"
  }
}

vnet_module = {
  vnet1 = {
    name                = "vnet-qa"
    location            = "Central India"
    resource_group_name = "rg-qa"
    address_space       = ["10.1.0.0/16"]
  }
}

subnet_module = {
  frontend = {
    name                 = "snet-frontend-qa"
    resource_group_name  = "rg-qa"
    virtual_network_name = "vnet-qa"
    address_prefixes     = ["10.1.1.0/24"]
  }
  backend = {
    name                 = "snet-backend-qa"
    resource_group_name  = "rg-qa"
    virtual_network_name = "vnet-qa"
    address_prefixes     = ["10.1.2.0/24"]
  }
}

pip_module = {
  frontend_pip = {
    name                = "pip-frontend-qa"
    location            = "Central India"
    resource_group_name = "rg-qa"
  }
  backend_pip = {
    name                = "pip-backend-qa"
    location            = "Central India"
    resource_group_name = "rg-qa"
  }
}

vm_module = {
  frontend_vm = {
    pip_name             = "pip-frontend-qa"
    nic_name             = "nic-frontend-qa"
    vm_name              = "vm-frontend-qa"
    location             = "Central India"
    resource_group_name  = "rg-qa"
    virtual_network_name = "vnet-qa"
    subnet_name          = "snet-frontend-qa"
    size                 = "Standard_B2s"
    admin_username       = "azureuser"
  }
  backend_vm = {
    pip_name             = "pip-backend-qa"
    nic_name             = "nic-backend-qa"
    vm_name              = "vm-backend-qa"
    location             = "Central India"
    resource_group_name  = "rg-qa"
    virtual_network_name = "vnet-qa"
    subnet_name          = "snet-backend-qa"
    size                 = "Standard_B2s"
    admin_username       = "azureuser"
  }
}
