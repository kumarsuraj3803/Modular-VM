
resource "azurerm_network_interface" "VM_Nic" {
  for_each = var.Dev_VMs
  name                = each.value.nicname
  location            = each.value.nic_location
  resource_group_name = each.value.rg_name

  dynamic "ip_configuration" {
    for_each = each.value.ip_configurations
    content {
      name                          = ip_configuration.value.name
    subnet_id                     = data.azurerm_subnet.subnets[each.key].id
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
  network_interface_ids = [azurerm_network_interface.VM_Nic[each.key].id]
  os_disk {
    caching              = each.value.os_disk.caching
    storage_account_type = each.value.os_disk.storage_account_type
  }
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}
