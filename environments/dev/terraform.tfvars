rg_name = {
  nextop_dev = {
    rg_name     = "nextop-dev-rg"
    rg_location = "centralindia"
  }
}

virtual_networks = {
  nextop_dev = {
    vnet_name    = "nextop-dev-vnet"
    vnet_location = "centralindia"
    rg_name      = "nextop-dev-rg"
    vnet_address = ["10.24.0.0/16"]
  }
}

subnets = {
  nextop_dev = {
    subnet_name         = "nextop-dev-subnet"
    resource_group_name = "nextop-dev-rg"
    vnet_name           = "nextop-dev-vnet"
    address_prefixes    = ["10.24.1.0/24"]
  }
}

vms = {
  nextop_dev = {
    vm_name           = "nextop-dev-vm"
    rg_name           = "nextop-dev-rg"
    location          = "centralindia"
    vm_size           = "Standard_B1s"
    admin_username    = "nextopadmin"
    admin_password     ="indian@nextops123"
    subnet_name       = "nextop-dev-subnet"
    vnet_name         = "nextop-dev-vnet"
    ssh_source_address = "122.161.51.20/32"

  }
}