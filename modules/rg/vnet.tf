resource "azurerm_virtual_network" "vnet" {
  address_space       = var.add_space
  name                = var.vnet_name
  location            = "eastus2"
  resource_group_name = var.rgname
}
resource "azurerm_subnet" "subnet1" {
  name                 = var.subnet1_name
  resource_group_name  = var.rgname
  virtual_network_name = var.vnet_name
  address_prefixes     = var.add_prefix
}
resource "azurerm_public_ip" "publicip" {
  name                = var.pubip_name
  allocation_method   = "Static"
  location            = "eastus2"
  resource_group_name = var.rgname
  sku = "Standard"
}
resource "azurerm_network_security_group" "nsg" {
  name                = var.nsg_name
  location            = azurerm_virtual_network.vnet.location
  resource_group_name = var.rgname
  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}
resource "azurerm_network_interface" "nic" {
  location            = azurerm_virtual_network.vnet.location
  name                = var.nic_name
  resource_group_name = var.rgname
  ip_configuration {
    name                          = "internal"
    subnet_id = azurerm_subnet.subnet1.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.publicip.id

  }
}
resource "azurerm_network_interface_security_group_association" "nsg_association" {
  network_interface_id      = azurerm_network_interface.nic.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}