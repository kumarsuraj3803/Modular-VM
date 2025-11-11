rgs = {
    rg1 = {
        rg_name = "suraj16640"
        rg_location = "centralindia"
    }
    rg2 = {
        rg_name = "suraj16641"
        rg_location = "centralindia"
    }
}
Vnets = {

    vnet1 = {
        vnetname = "vnet1640"
vnet_location = "centralindia"
rg_name = "suraj16640"
address_space = ["10.0.0.0/16"]
subnet = {
subnet1 = {
    name = "Frontend_subnet"
    address_prefixes = ["10.0.0.0/20"]
}
subnet2 = {
    name = "Backend_subnet"
    address_prefixes = ["10.1.0.0/16"]
}
}
    }
    }


pips = {
    pip1 = {
    pip_name = "frontendpip"
  rg_name = "suraj16640"
  pip_location = "centralindia"
  allocation_method = "Static"
}

pip2 = {
    pip_name = "backendpip"
  rg_name = "suraj16640"
  pip_location = "centralindia"
  allocation_method = "Static"
}
}



Dev_VMs = {
  VM1 = {
    nicname                = "Frontend_nic"
 nic_location            = "centralindia"
  rg_name = "suraj16640"

  ip_configurations = {
   config1 = {
      name                          = "internal"
    private_ip_address_allocation = "Dynamic"
    }
    }
  vm_name = "Frontend_VM"
  vm_location = "centralindia"
  rg_name = "suraj16640"
   size                = "Standard_F2"
   subnet_name = "Frontend_subnet"
    vnet_name = "vnet1640"
    pip_name = "frontendpip"
  admin_username = "suraj@123"

  os_disk = {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }}

#   VM2 = {
#   vm_name = "Backend_VM"
#   vm_location = "centralindia"
#   rg_name = "suraj16640"
#    size                = "Standard_F2"
#    subnet_name = "Backend_subnet"
#     vnet_name = "vnet1640"
#     pip_name = "backendpip"
#   admin_username = "suraj@1234"
#   os_disk = {
#     caching              = "ReadWrite"
#     storage_account_type = "Standard_LRS"
#   }}
}