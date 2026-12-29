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

variable "subnet1_name" {
  type = string
  description = "This variable is used to declare the subnet1 name"
  default = "azure-vm-subnet1"
}
variable "add_prefix" {
  type = list(string)
  description = "This variable is used to declare the subnet IP address"
  default = ["10.0.1.0/24"]
}
variable "pubip_name" {
  type = string
  description = "This variable is used to declare the subnet1 name"
  default = "azure-vm-publicip"
}
variable "nsg_name" {
  type = string
  description = "This variable is used to declare the network security group name"
  default = "azure-vm-nsg"
}
variable "nic_name" {
  type = string
  description = "This variable is used to declare the network interface name"
  default = "azurerm-vm-nic"
}
variable "vm_name" {
  type    = string
  default = "Webserver-linux"
}

variable "vm_size" {
  type    = string
  default = "Standard_D2als_v7"
}

variable "admin_username" {
  type    = string
  default = "azureuser"
}
variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus2"
}

