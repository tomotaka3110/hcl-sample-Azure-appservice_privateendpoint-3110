data "terraform_remote_state" "network" {
  backend = "local"
  config = { path = "../../prod/network/terraform.tfstate" }
}

resource "azurerm_network_interface" "nic" {
  name                = var.bastion_nic_name
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "ipcfg"
    subnet_id                     = data.terraform_remote_state.network.outputs.subnet_bastion_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.pip.id
  }
}

resource "azurerm_public_ip" "pip" {
  name                = var.bastion_pip_name
  resource_group_name = var.resource_group_name
  location            = var.location
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_network_security_group" "nsg" {
  name                = var.bastion_nsg_name
  location            = var.location
  resource_group_name = var.resource_group_name

  security_rule {
    name                       = "ssh"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_network_interface_security_group_association" "nic_nsg" {
  network_interface_id      = azurerm_network_interface.nic.id
  network_security_group_id = azurerm_network_security_group.nsg.id
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                = var.bastion_vm_name
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = "Standard_B1s"
  admin_username      = var.admin_username
  network_interface_ids = [azurerm_network_interface.nic.id]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.admin_ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

module "blob" {
  source = "../../modules/storage/blobContainer"

  subscription_id         = var.subscription_id
  location                = var.location
  resource_group_name     = var.resource_group_name
  storage_account_name    = var.storage_account_name
  storage_container_name  = var.storage_container_name
}

module "blob_pe" {
  source = "../../modules/network/privateendpoint"

  subscription_id       = var.subscription_id
  location              = var.location
  resource_group_name   = var.resource_group_name
  private_endpoint_name = var.blob_pe_name
  subnet_id             = data.terraform_remote_state.network.outputs.subnet_pe_id
  target_resource_id    = module.blob.storage_account_id
  subresource_names     = ["blob"]
  private_dns_zone_name = var.blob_private_dns_zone_name
  vnet_id               = data.terraform_remote_state.network.outputs.vnet_main_id
  vnet_link_name        = var.vnet_link_name_blob
}
