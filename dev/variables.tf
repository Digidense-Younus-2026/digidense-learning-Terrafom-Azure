variable "devrgname" {
  type = string
}
variable "tags" {
  type = object({
    Env        = string
    Managed_by = string
    Billing    = string
    Budget     = number
  })
  description = "This is the standard tags"
}
variable "devadd_space" {
  type = list(string)
}
variable "devvnet_name" {
  type = string
}
variable "devsubnet1_name" {
  type = string
}
variable "devadd_prefix" {
  type = list(string)
}
variable "devpubip_name" {
  type = string
}
variable "devnsg_name" {
  type = string
}
variable "devnic_name" {
  type = string
}
variable "devvm_name" {
  type = string
}



