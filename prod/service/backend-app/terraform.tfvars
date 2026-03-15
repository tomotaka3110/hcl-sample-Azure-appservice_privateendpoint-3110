subscription_id     = "0f300a40-6e45-461e-b2e7-3aca5e6c61db"
location            = "japaneast"
resource_group_name = "rg-je-appservice-terraform-3110-001"

asp_name = "appservice-plan-3110"
sku      = "P0v4"
os_type  = "Linux"

app1_name           = "appservice-3110"
java_server         = "TOMCAT"
java_server_version = "9.0"
java_version        = "17"
appservice_fqdn     = "appservice-3110.azurewebsites.net"

private_dns_zone_name = "privatelink.azurewebsites.net"
vnet_link_name_appsvc = "vnetlink-appsvc"
appsvc_pe_name_sites  = "pe-appservice-3110-sites"

agw_name                  = "appgw-3110"
pip_name                  = "appgw-pip-3110"
pip_domain_name_label     = "appgw-pip-3110"
agw_sku                   = "Standard_v2"
agw_capacity              = 1
frontend_port_name        = "feport-80-3110"
listener_name             = "lstn-http-3110"
rule_name                 = "rule-http-3110"
backend_pool_name         = "beap-3110"
backend_http_settings_name = "be-httpset-3110"
probe_name                = "probe-http"

appservice_access_url = "http://appgw-pip-3110.japaneast.cloudapp.azure.com/"
