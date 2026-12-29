devrgname = "dev-rg-2"
tags = {
  Env        = "dev"
  Managed_by = "Terraform"
  Billing    = "Project"
  Budget     = 100
}
devadd_space = ["10.0.0.0/16"]
devvnet_name = "azure-vm-net"
devsubnet1_name = "azure-vm-subnet1"
devadd_prefix = ["10.0.1.0/24"]
devpubip_name = "azure-vm-publicip"
devnsg_name = "azure-vm-nsg"
devnic_name = "azurerm-vm-nic"
devvm_name = "Webserver-linux"