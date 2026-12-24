rg_name = {
  nextop_prod = {
    rg_name     = "nextop-prod-rg"
    rg_location = "centralindia"
  }
}

virtual_networks = {
  nextop_prod = {
    vnet_name     = "nextop-prod-vnet"
    vnet_location = "centralindia"
    rg_name       = "nextop-prod-rg"
    vnet_address  = ["10.26.0.0/16"]
  }
}

subnets = {
  nextop_prod = {
    subnet_name         = "nextop-prod-subnet"
    resource_group_name = "nextop-prod-rg"
    vnet_name           = "nextop-prod-vnet"
    address_prefixes    = ["10.26.1.0/24"]
  }
}

vms = {
  nextop_prod = {
    vm_name           = "nextop-prod-vm"
    rg_name           = "nextop-prod-rg"
    location          = "centralindia"
    vm_size           = "Standard_B1s"
    admin_username    = "nextopadmin"
    admin_password    = "REPLACE_WITH_A_STRONG_PROD_PASSWORD"
    subnet_name       = "nextop-prod-subnet"
    vnet_name         = "nextop-prod-vnet"
    ssh_source_address = "203.0.113.10/32"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts-gen2"
    image_version   = "latest"
  }
}