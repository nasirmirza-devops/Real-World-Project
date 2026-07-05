variable "subnets" {
  type = map(object({
    name       = string
    rg_name    = string
    vnet       = string
    a_prefixes = list(string)
  }))
  description = "Map of subnets configuration passed from parent"
}