subscription_id     = "0f300a40-6e45-461e-b2e7-3aca5e6c61db"
location            = "japaneast"
resource_group_name = "rg-je-appservice-terraform-3110-001"

postgresql_location        = "japaneast"
db_server_name             = "postgresql-fs-3110"
postgresql_version         = "17"
sku_name                   = "B_Standard_B1ms"
storage_mb                 = 32768
administrator_login        = "dbadmin3110"
administrator_password     = "database!12345"
backup_retention_days      = 7
high_availability          = "Disabled"
maintenance_day_of_week    = null
maintenance_start_hour     = null

postgresql_private_dns_zone_name   = "privatelink.postgres.database.azure.com"
postgresql_pe_name                 = "pe-postgresql-3110"
postgresql_pe_subresource_names    = "postgresqlServer"
vnet_link_name_pg                  = "vnetlink-pg"
