module "base_infra_rg" {
  source = "../modules/rg"
  rgname = var.devrgname
  tags = var.tags
  add_space = var.devadd_space
  vnet_name = var.devvnet_name
  subnet1_name = var.devsubnet1_name
  pubip_name = var.devpubip_name
  nsg_name = var.devnsg_name
  nic_name = var.devnic_name
  vm_name = var.devvm_name
}