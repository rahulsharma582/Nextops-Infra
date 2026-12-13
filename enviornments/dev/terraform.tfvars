resource_groups = {
  dev = {
    name     = "rg-nextops-dev"
    location = "East US"
  }
}

vnets = {
  dev = {
    name                = "vnet-nextops-dev"
    resource_group_name = "rg-nextops-dev"
    location            = "East US"
    address_space       = ["10.10.0.0/16"]
  }
}

subnets = {
  dev = {
    name                 = "snet-nextops-dev"
    resource_group_name  = "rg-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

linux_vms = {
  dev_vm = {
    name                = "vm-nextops-dev"
    resource_group_name = "rg-nextops-dev"
    location            = "East US"
    subnet_name         = "snet-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    size                = "Standard_B1s"
    admin_username      = "azureadmin"
    admin_password      = "DevPassword123!"
  }
}