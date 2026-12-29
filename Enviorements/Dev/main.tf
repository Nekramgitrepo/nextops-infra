module "Azurerm_resource_group" {
  source = "../../Modules/Azurerm_resource_group"
  rgs    = var.rgs
}

module "Azurerm_virtual_network" {
  source = "../../Modules/Azurerm_virtual_network"
  vnets  = var.vnets

  depends_on = [
    module.Azurerm_resource_group
  ]
}

module "Azurerm_subnet" {
  source = "../../Modules/Azurerm_subnet"
  snets  = var.snets

  depends_on = [
    module.Azurerm_virtual_network
  ]
}

module "Azurerm_Public_ip" {
  source = "../../Modules/Azurerm_Public_ip"
  pip    = var.pip

  depends_on = [
    module.Azurerm_resource_group
  ]
}

module "Azurerm_network_interface" {
  source = "../../Modules/Azurerm_network_interface"
  nic    = var.nic

  depends_on = [
    module.Azurerm_subnet,
    module.Azurerm_Public_ip
  ]
}

module "Azurerm_Virtual_machine" {
  source = "../../Modules/Azurerm_Virtual_machine"
  vms    = var.vms

  depends_on = [
    module.Azurerm_network_interface
  ]
}