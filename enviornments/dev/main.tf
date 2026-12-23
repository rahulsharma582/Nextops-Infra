module "resource_group" {
  source         = "../../modules/azurem_resource_group"
  resource_group = var.resource_groups
}

module "virtual_network" {
  source     = "../../modules/azurerm_virtual_network"
  depends_on = [module.resource_group]
  vnets      = var.vnets
}

module "subnet" {
  source     = "../../modules/azurerm_subnet"
  depends_on = [module.virtual_network]
  subnets    = var.subnets
}

module "linux_virtual_machine" {
  source               = "../../modules/azurerm_linux_virtual_machine"
  depends_on           = [module.subnet]
  linux_vms            = var.linux_vms
  admin_ssh_public_key = var.admin_ssh_public_key
}

module "container_registry" {
  source     = "../../modules/azurerm_container_registry"
  depends_on = [module.resource_group]

  acr = var.acr
}
