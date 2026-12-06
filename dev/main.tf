module "base_infra_rg" {
  source = "../modules/rg"
  rgname = var.devrgname
  tags = var.tags
}
