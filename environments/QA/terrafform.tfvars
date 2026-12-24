rg_name = {
  nextop_qa = {
    rg_name     = "nextop-qa-rg"
    rg_location = "centralindia"
  }
}

virtual_networks = {
  nextop_qa = {
    vnet_name     = "nextop-qa-vnet"
    vnet_location = "centralindia"
    rg_name       = "nextop-qa-rg"
    vnet_address  = ["10.25.0.0/16"]
  }
}

subnets = {
  nextop_qa = {
    subnet_name         = "nextop-qa-subnet"
    resource_group_name = "nextop-qa-rg"
    vnet_name           = "nextop-qa-vnet"
    address_prefixes    = ["10.25.1.0/24"]
  }
}

vms = {
  nextop_qa = {
    vm_name           = "nextop-qa-vm"
    rg_name           = "nextop-qa-rg"
    location          = "centralindia"
    vm_size           = "Standard_B1s"
    admin_username    = "nextopadmin"
    admin_password    = "REPLACE_WITH_A_STRONG_QA_PASSWORD"
    subnet_name       = "nextop-qa-subnet"
    vnet_name         = "nextop-qa-vnet"
    ssh_source_address = "203.0.113.10/32"

    image_publisher = "Canonical"
    image_offer     = "0001-com-ubuntu-server-jammy"
    image_sku       = "22_04-lts-gen2"
    image_version   = "latest"
  }
}