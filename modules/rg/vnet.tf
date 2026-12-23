resource "azurerm_virtual_network" "vnet" {
  address_space       = var.add_space
  name                = var.vnet_name
  location            = "eastus2"
  resource_group_name = var.rgname
}