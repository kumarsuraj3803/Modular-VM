variable "rgs" {
  
}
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

variable "pips" {
  type = map(object({
  pip_name = string
  rg_name = string
  pip_location = string
  allocation_method = string
}))
  
}


variable "nics" {
  description = "Map of NIC configurations"
  type = map(object({
    nicname     = string
    nic_location = string
    rg_name     = string
    ip_configuration = list(object({
      name                          = string
      subnet_id                     = string
      private_ip_address_allocation = string
    }))
  }))
}



variable "Dev_VMs" {
  description = "Map of Linux VM configurations"
  type = map(object({
    vm_name            = string
    vm_location        = string
    rg_name            = string
    size               = string
    admin_username     = string
    network_interface_ids = list(string)
  }))
}



variable "datasubnet" {
  description = "Map of subnet configurations"
  type = map(object({
    subnet_name        = string
    vnet_name          = string
    rg_name            = string
  }))
}

variable "data_pips" {
  description = "Map of public IP configurations for data resources"
  type = map(object({
    datapip_name = string
    datarg_name  = string
  }))
}


