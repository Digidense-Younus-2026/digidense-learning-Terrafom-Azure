module "base_infra_rg" {
  source = "../modules/rg"
  rgname = var.devrgname
  tags = var.tags
  add_space = var.devadd_space
  vnet_name = var.devvnet_name
}