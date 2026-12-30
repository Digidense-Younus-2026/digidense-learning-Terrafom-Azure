resource "azurerm_resource_group" "mainvg" {
  location = var.location
  name     = var.rgname
  tags     = var.tags
}
resource "azurerm_linux_virtual_machine" "mainvm" {
  name                = var.vm_name
  computer_name       = var.vm_name
  resource_group_name = var.rgname
  location            = var.location
  admin_username      = var.admin_username
  admin_password      = "P@$$w0rd1234!"
  size                = var.vm_size
  # Network Interface Association
  network_interface_ids = [
    azurerm_network_interface.nic.id
  ]

  # Disable Password Authentication
  disable_password_authentication = false

  # # SSH Public Key Authentication
  # admin_ssh_key {
  #   username   = var.admin_username
  #   public_key = file("C:/Users/HP/.ssh/id_ed25519.pub")
  # }

  # Operating System Disk
  os_disk {
    name                 = "linux-vm-os-disk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  # Ubuntu 22.04 LTS Image
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  # Boot Diagnostics
  boot_diagnostics {}
}