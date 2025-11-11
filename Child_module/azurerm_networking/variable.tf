variable "Vnets" {
  type = map(object({
    vnetname = string
    vnet_location= string
    rg_name = string
    address_space = list(string)
   
subnet        = map(object({
      name              = string
      address_prefixes  = list(string)


    }))
  }))
}

