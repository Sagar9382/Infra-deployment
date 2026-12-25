module "azurerm_resource_group" {
  source   = "../../Child_Module/resource_group"
  rg_child = var.rg_module
}

module "azurerm_virtual_network" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../Child_Module/virtual_network"
  vnet_child = var.vnet_module
}

module "azurerm_subnet" {
  depends_on   = [module.azurerm_virtual_network]
  source       = "../../Child_Module/subnet"
  subnet_child = var.subnet_module
}

module "azurerm_public_ip" {
  depends_on = [module.azurerm_resource_group]
  source     = "../../Child_Module/public_ip"
  pip_child  = var.pip_module
}

module "azurerm_virtual_machine" {
  depends_on        = [module.azurerm_subnet, module.azurerm_public_ip]
  source            = "../../Child_Module/virtual_machine"
  vm_child          = var.vm_module
  vm_admin_password = var.vm_admin_password
}
