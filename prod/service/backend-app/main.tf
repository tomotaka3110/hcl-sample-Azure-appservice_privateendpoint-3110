data "terraform_remote_state" "network" {
  backend = "local"
  config = { path = "../../network/terraform.tfstate" }
}

resource "azurerm_service_plan" "asp" {
  name                = var.asp_name
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = var.os_type
  sku_name            = var.sku
}

resource "azurerm_linux_web_app" "app" {
  name                = var.app1_name
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.asp.id
  public_network_access_enabled = false
  virtual_network_subnet_id     = data.terraform_remote_state.network.outputs.subnet_appsvc_integ_id

  site_config {
    application_stack {
      java_server         = var.java_server
      java_server_version = var.java_server_version
      java_version        = var.java_version
    }
  }
}

module "appsvc_pe_sites" {
  source = "../../../modules/network/privateendpoint"

  subscription_id       = var.subscription_id
  location              = var.location
  resource_group_name   = var.resource_group_name
  private_endpoint_name = var.appsvc_pe_name_sites
  subnet_id             = data.terraform_remote_state.network.outputs.subnet_pe_id
  target_resource_id    = azurerm_linux_web_app.app.id
  subresource_names     = ["sites"]
  private_dns_zone_name = var.private_dns_zone_name
  vnet_id               = data.terraform_remote_state.network.outputs.vnet_main_id
  vnet_link_name        = var.vnet_link_name_appsvc

  depends_on = [azurerm_linux_web_app.app]
}

resource "azurerm_public_ip" "pip" {
  name                = var.pip_name
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  domain_name_label   = var.pip_domain_name_label
}

resource "azurerm_application_gateway" "agw" {
  name                = var.agw_name
  location            = var.location
  resource_group_name = var.resource_group_name

  sku {
    name     = var.agw_sku
    tier     = var.agw_sku
    capacity = var.agw_capacity
  }

  gateway_ip_configuration {
    name      = "agw-ipcfg"
    subnet_id = data.terraform_remote_state.network.outputs.subnet_appgw_id
  }

  frontend_ip_configuration {
    name                 = "agw-feip"
    public_ip_address_id = azurerm_public_ip.pip.id
  }

  frontend_port {
    name = var.frontend_port_name
    port = 80
  }

  backend_address_pool {
    name  = var.backend_pool_name
    fqdns = [var.appservice_fqdn]
  }

  backend_http_settings {
    name                                = var.backend_http_settings_name
    cookie_based_affinity               = "Disabled"
    port                                = 80
    protocol                            = "Http"
    pick_host_name_from_backend_address = true
    probe_name                          = var.probe_name
    request_timeout                     = 30
  }

  probe {
    name                                      = var.probe_name
    protocol                                  = "Http"
    path                                      = "/health.jsp"
    interval                                  = 30
    timeout                                   = 30
    unhealthy_threshold                       = 3
    pick_host_name_from_backend_http_settings = true
  }

  http_listener {
    name                           = var.listener_name
    frontend_ip_configuration_name = "agw-feip"
    frontend_port_name             = var.frontend_port_name
    protocol                       = "Http"
  }

  request_routing_rule {
    name                       = var.rule_name
    rule_type                  = "Basic"
    http_listener_name         = var.listener_name
    backend_address_pool_name  = var.backend_pool_name
    backend_http_settings_name = var.backend_http_settings_name
    priority                   = 100
  }

  depends_on = [module.appsvc_pe_sites]
}
