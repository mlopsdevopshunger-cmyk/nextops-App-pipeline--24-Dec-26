module "resource_group" {
  source = "../../modules/azurerm_resource_group"

  rg_name = var.rg_name
}

module "virtual_network" {
  source     = "../../modules/azurerm_virtual_network"
  depends_on = [module.resource_group]

  virtual_networks = var.virtual_networks
}

module "subnet" {
  source     = "../../modules/azurerm_subnet"
  depends_on = [module.virtual_network]

  subnets = var.subnets
}

module "ubuntu_virtual_machine" {
  source     = "../../modules/azurerm_ubuntu_virtual_machine"
  depends_on = [module.subnet]

  vms = var.vms
}