
module "resource_group" {
  source   = "../Child Modules/azurerm_resource_group"
  rg_name  = var.resource_group_name
  location = var.azure_region
}

module "virtual_network" {
  source        = "../Child Modules/azurerm_virtual_network"
  vnet_name     = var.vnet_name
  rg_name       = var.resource_group_name
  location      = var.azure_region
  address_space = var.vnet_address_space

  depends_on = [module.resource_group]
}

module "subnet" {
  source  = "../Child Modules/azurerm_subnet"
  subnets = var.subnet_map

  depends_on = [module.virtual_network]
}