variable "resource_group_name" {
  type        = string
  description = "Main Resource Group Name"
}

variable "azure_region" {
  type        = string
  description = "Azure deployment region"
  default     = "East US"
}

variable "vnet_name" {
  type        = string
  description = "Name of the Virtual Network"
}

variable "vnet_address_space" {
  type        = list(string)
  description = "Address space for VNet"
}

variable "subnet_map" {
  type = map(object({
    name       = string
    rg_name    = string
    vnet       = string
    a_prefixes = list(string)
  }))
  description = "Map of all subnets to pass to child module"
}