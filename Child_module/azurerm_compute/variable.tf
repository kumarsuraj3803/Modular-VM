variable "Dev_VMs" {
  type = map(object({
    nicname                = string
nic_location            = string
rg_name = string
ip_configurations = map(object({
  name = string
  private_ip_address_allocation = string
}))
 vm_name            = string
  vm_location        = string
    subnet_name = string
    vnet_name = string
    pip_name = string
    size               = string
    admin_username     = string
    os_disk = map(string)
   
  }))
  
}