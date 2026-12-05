module "base_infra" {
  source = "../modules"
  rgname = var.dev1rgname
  tags = var.tags
}