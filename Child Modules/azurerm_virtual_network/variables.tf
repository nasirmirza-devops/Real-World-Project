variable "vnet_name" {
  type        = string
  description = "Virtual Network ka naam"
}

variable "rg_name" {
  type        = string
  description = "Resource group jisme VNet banega"
}

variable "location" {
  type        = string
  description = "Azure Region"
}

variable "address_space" {
  type        = list(string)
  description = "VNet ka CIDR block/address space"
}