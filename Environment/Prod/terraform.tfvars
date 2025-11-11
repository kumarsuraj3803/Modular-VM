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


datasubnet = {
  "subnet1" = {
    subnet_name = "subnet-dev-1"
    vnet_name   = "vnet-dev"
    rg_name     = "rg-dev"
  }
  "subnet2" = {
    subnet_name = "subnet-dev-2"
    vnet_name   = "vnet-dev"
    rg_name     = "rg-dev"
  }
}


data_pips = {
  "pip1" = {
    datapip_name = "data-public-ip-1"
    datarg_name  = "rg-data-1"
  },
  "pip2" = {
    datapip_name = "data-public-ip-2"
    datarg_name  = "rg-data-2"
  }
}

Dev_VMs= {
  VM1 = {
  vm_name = "Frontend_VM"
  vm_location = "centralindia"
  rg_name = "suraj16640"
   size                = "Standard_F2"
  admin_username = "suraj@123"
  network_interface_ids = azurerm_public_ip.data_pips[each.key].id
  os_disk = {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

}
}