subscription_id     = "0f300a40-6e45-461e-b2e7-3aca5e6c61db"
location            = "japaneast"
resource_group_name = "rg-je-appservice-terraform-3110-001"

bastion_vm_name  = "bastion-je-3110"
bastion_nic_name = "bastion-je-3110-nic"
bastion_pip_name = "bastion-je-3110-pip"
bastion_nsg_name = "bastion-je-3110-nsg"

admin_username       = "azureuser"
admin_ssh_public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCTP5SEB4jMetDnI5px6MqOeHvUnarEFSMoScVrSyivtRPHdg0Xvxr5zs11b3RMxI/Se9R+PXLsZnx1n6KC7By5HB/a6nWGDVZdQZysfkcaD/zXEuEqXzZZYilv5JhCfZa+nALc9PlzZoVBanS3pTwVlJaXL7cowa479NWoD7SF1Hw9sPODBZmvq7xmHa/lGgjBXIbkGV4Hi4d659xXrkVgLBHFqOloZUYHKBVVL8sNyL3vjYuvD2cCRZH6HMxz7itN/eSVw2oiMctvzmsykBLA/g9D2GdC/uebFEbpSc8xsox/IBPKbDb7C09UfbW7Yyrz9BZqKOy4S1wX17N1DIkX rsa-key-20260217"

storage_account_name   = "storageaccount3110"
storage_container_name = "storage-container-3110"

blob_pe_name               = "pe-blob-3110"
blob_private_dns_zone_name = "privatelink.blob.core.windows.net"
vnet_link_name_blob        = "vnetlink-blob"
