devrgname = "dev-rg-2"
tags = {
  Env        = "dev"
  Managed_by = "Terraform"
  Billing    = "Project"
  Budget     = 100
}
devadd_space = ["10.0.0.0/16"]
devvnet_name = "azure-vm-net"