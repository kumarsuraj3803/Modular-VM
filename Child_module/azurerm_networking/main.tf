resource "azurerm_virtual_network" "Vnets" {
    for_each = var.Vnets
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

