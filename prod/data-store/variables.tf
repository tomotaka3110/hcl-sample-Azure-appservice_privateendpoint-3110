variable "subscription_id" { type = string }
variable "location" { type = string }
variable "resource_group_name" { type = string }
variable "postgresql_location" { type = string }
variable "db_server_name" { type = string }
variable "postgresql_version" { type = string }
variable "sku_name" { type = string }
variable "storage_mb" { type = number }
variable "administrator_login" { type = string }
variable "administrator_password" {
  type      = string
  sensitive = true
}
variable "backup_retention_days" { type = number }
variable "high_availability" { type = string }
variable "maintenance_day_of_week" {
  type    = number
  default = null
}
variable "maintenance_start_hour" {
  type    = number
  default = null
}
variable "postgresql_private_dns_zone_name" { type = string }
variable "postgresql_pe_name" { type = string }
variable "postgresql_pe_subresource_names" { type = string }
variable "vnet_link_name_pg" { type = string }
