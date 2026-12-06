module "base_infra_rg" {
  source = "../modules/rg"
  rgname = var.devrgname
  tags = var.tags
}

moved {
  from = module.base_infra.azurerm_resource_group.mainvg
  to   = module.base_infra_rg.azurerm_resource_group.mainvg
}