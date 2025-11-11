resource "azurerm_resource_group" "rgs"{
    for_each = var.rgs
    name = each.value.rg_name
    location = each.value.rg_location
}

resource "azurerm_virtual_network" "Vnets" {
    for_each = var.Vnets
    depends_on = [ azurerm_resource_group.rgs ]
  name                = each.value.vnetname
  location            = each.value.vnet_location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space
  
 dynamic "subnet" {
    for_each = each.value.subnet
    content {
name             = subnet.value.name
    address_prefixes = subnet.value.address_prefixes
    }
    
  }
}

resource "azurerm_public_ip" "PIPS" {
  for_each = var.pips
  depends_on = [ azurerm_virtual_network.Vnets ]
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
  location            = each.value.pip_location
  allocation_method   = each.value.allocation_method

}

resource "azurerm_network_interface" "VM_Nic" {
  for_each = var.nics
  name                = each.value.nicname
  location            = each.value.nic_location
  resource_group_name = each.value.rg_name

  dynamic "ip_configuration" {
    for_each = each.value.ip_configuration
    content {
      name                          = ip_configuration.value.name
    subnet_id                     = azurerm_subnet.subnets [each.key].id
    private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
    }
    
  }
}



resource "azurerm_linux_virtual_machine" "Dev_VMs" {
  for_each = var.Dev_VMs
  name = each.value.vm_name
  location = each.value.vm_location
  resource_group_name = each.value.rg_name
   size                = each.value.size
  admin_username      = each.value.admin_username
  network_interface_ids = azurerm_public_ip.data_pips[each.key].id
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
}
