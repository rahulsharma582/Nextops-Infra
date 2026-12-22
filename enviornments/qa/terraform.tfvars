resource_groups = {
  qa = {
    name     = "rg-nextops-qa"
    location = "East US"
  }
}

vnets = {
  qa = {
    name                = "vnet-nextops-qa"
    resource_group_name = "rg-nextops-qa"
    location            = "East US"
    address_space       = ["10.20.0.0/16"]
  }
}

subnets = {
  qa = {
    name                 = "snet-nextops-qa"
    resource_group_name  = "rg-nextops-qa"
    virtual_network_name = "vnet-nextops-qa"
    location             = "East US"
    address_prefixes     = ["10.20.1.0/24"]
  }
}

linux_vms = {
  qa_vm = {
    name                 = "vm-nextops-qa"
    resource_group_name  = "rg-nextops-qa"
    location             = "East US"
    subnet_name          = "snet-nextops-qa"
    virtual_network_name = "vnet-nextops-qa"
    size                 = "Standard_B2s"
    admin_username       = "azureadmin"
  }
}

acr = {
  qa_acr = {
    acr_name            = "nextopsfrontendqa"
    resource_group_name = "rg-nextops-qa"
    location            = "East US"
    sku                 = "Standard"
  }
}