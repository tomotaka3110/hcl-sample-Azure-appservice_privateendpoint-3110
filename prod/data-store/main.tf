data "terraform_remote_state" "network" {
  backend = "local"
  config = { path = "../network/terraform.tfstate" }
}

resource "azurerm_postgresql_flexible_server" "pg" {
  name                   = var.db_server_name
  resource_group_name    = var.resource_group_name
  location               = var.postgresql_location
  version                = var.postgresql_version
  sku_name               = var.sku_name
  storage_mb             = var.storage_mb
  administrator_login    = var.administrator_login
  administrator_password = var.administrator_password
  backup_retention_days  = var.backup_retention_days
  public_network_access_enabled = false

  dynamic "high_availability" {
    for_each = var.high_availability == "Disabled" ? [] : [var.high_availability]
    content { mode = high_availability.value }
  }

  dynamic "maintenance_window" {
    for_each = var.maintenance_day_of_week == null ? [] : [1]
    content {
      day_of_week  = var.maintenance_day_of_week
      start_hour   = var.maintenance_start_hour
      start_minute = 0
    }
  }
}

module "pg_pe" {
  source = "../../modules/network/privateendpoint"

  subscription_id       = var.subscription_id
  location              = var.location
  resource_group_name   = var.resource_group_name
  private_endpoint_name = var.postgresql_pe_name
  subnet_id             = data.terraform_remote_state.network.outputs.subnet_pe_id
  target_resource_id    = azurerm_postgresql_flexible_server.pg.id
  subresource_names     = [var.postgresql_pe_subresource_names]
  private_dns_zone_name = var.postgresql_private_dns_zone_name
  vnet_id               = data.terraform_remote_state.network.outputs.vnet_main_id
  vnet_link_name        = var.vnet_link_name_pg

  depends_on = [azurerm_postgresql_flexible_server.pg]
}
