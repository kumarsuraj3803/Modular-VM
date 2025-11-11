# Module Calling 

module "rg" {
  source = "../../Child_module/azurerm_rg"
  rgs = var.rgs
}

module "networking" {
  depends_on = [ module.rg ]
source = "../../Child_module/azurerm_networking"  
Vnets = var.Vnets
}

module "PIP" {
  depends_on = [ module.networking ]
  source = "../../Child_module/azurerm_pip"
  pips = var.pips
  }

module "compute" {
  depends_on = [ module.networking, module.PIP ]
  source = "../../Child_module/azurerm_compute"
  Dev_VMs = var.Dev_VMs
}