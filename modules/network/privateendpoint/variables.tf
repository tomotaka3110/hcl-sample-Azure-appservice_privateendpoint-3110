variable "subscription_id" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "private_endpoint_name" { type = string }
variable "subnet_id" { type = string }
variable "target_resource_id" { type = string }
variable "subresource_names" { type = list(string) }
variable "private_dns_zone_name" { type = string }
variable "vnet_id" { type = string }
variable "vnet_link_name" {
  type = string
  validation {
    condition     = can(regex("^[A-Za-z0-9-]{1,32}$", var.vnet_link_name))
    error_message = "vnet_link_name は英数字とハイフンのみ、32文字以内。"
  }
}
