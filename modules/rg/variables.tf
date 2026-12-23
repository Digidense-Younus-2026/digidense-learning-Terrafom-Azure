variable "rgname" {
  type = string
  description = "This variable is used for declare the resource group name"
  default = "dummy-rg"
}

variable "tags" {
  type = object({
    Env = string
    Managed_by = string
    Billing = string
    Budget = number
  })
  description = "This is the standard tags"
  default = {
    Env = "dev"
    Managed_by = "Terraform"
    Billing = "Project"
    Budget = 100
  }
}
variable "add_space" {
  type = list(string)
  description = "This variable is used to declare the vnet IP address"
  default = ["10.0.0.0/16"]
}

variable "vnet_name" {
  type = string
  description = "This variable is used to declare the vnet name"
  default = "azure-vm-net"
}
