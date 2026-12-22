resource_groups = {
  prod = {
    name     = "rg-nextops-prod"
    location = "East US"
  }
}

vnets = {
  prod = {
    name                = "vnet-nextops-prod"
    resource_group_name = "rg-nextops-prod"
    location            = "East US"
    address_space       = ["10.30.0.0/16"]
  }
}

subnets = {
  prod = {
    name                 = "snet-nextops-prod"
    resource_group_name  = "rg-nextops-prod"
    virtual_network_name = "vnet-nextops-prod"
    location             = "East US"
    address_prefixes     = ["10.30.1.0/24"]
  }
}

linux_vms = {
  prod_vm = {
    name                 = "vm-nextops-prod"
    resource_group_name  = "rg-nextops-prod"
    location             = "East US"
    subnet_name          = "snet-nextops-prod"
    virtual_network_name = "vnet-nextops-prod"
    size                 = "Standard_B2s"
    admin_username       = "azureadmin"
  }
}

acr = {
  prod_acr = {
    acr_name            = "nextopsfrontendprod"
    resource_group_name = "rg-nextops-prod"
    location            = "East US"
    sku                 = "Standard"
  }
}