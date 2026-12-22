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
    location             = "East US"
    address_prefixes     = ["10.10.1.0/24"]
  }
}

linux_vms = {
  dev_vm = {
    name                 = "vm-nextops-dev"
    resource_group_name  = "rg-nextops-dev"
    location             = "East US"
    subnet_name          = "snet-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
<<<<<<< HEAD
    size                 = "Standard_D2sV3"
=======
    size                 = "Standard_B2s"
>>>>>>> 00488ee1e043f0bd4bdef3bc63e40c2b52d133b2
    admin_username       = "azureadmin"
  }
}
git add enviornments/dev/terraform.tfvars
git commit -m "Resolve terraform tfvars merge conflict"