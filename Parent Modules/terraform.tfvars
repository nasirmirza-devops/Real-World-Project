resource_group_name = "rg-nasir"
azure_region        = "East US"

vnet_name          = "vnet-nasir"
vnet_address_space = ["10.0.0.0/16"]

subnet_map = {
  subnet1 = {
    name       = "subnet-vm01"
    rg_name    = "rg-nasir"
    vnet       = "vnet-nasir"
    a_prefixes = ["10.0.1.0/24"]
  }
  subnet2 = {
    name       = "subnet-vm02"
    rg_name    = "rg-nasir"
    vnet       = "vnet-nasir"
    a_prefixes = ["10.0.2.0/24"]
  }
  subnet3 = {
    name       = "subnet-bastion"
    rg_name    = "rg-nasir"
    vnet       = "vnet-nasir"
    a_prefixes = ["10.0.3.0/26"]
  }
}