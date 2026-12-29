rgs = {
  nextops = {
    name     = "application"
    location = "South India"
  }
}

vnets = {
  vnet = {
    name                = "vnet-nextops"
    location            = "South India"
    resource_group_name = "application"
    address_space       = ["10.0.0.0/16"]
  }
}

snets = {
  subnet = {
    name                 = "subnet-nextops"
    resource_group_name  = "application"
    virtual_network_name = "vnet-nextops"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

pip = {
  pipnextop = {
    name                = "piptop"
    resource_group_name = "application"
    location            = "South India"
    allocation_method   = "Static"
  }
}

nic = {
  nicnextop = {
    nic_name                  = "nextopnic"
    vnet_name                 = "vnet-nextops"
    subnet_name               = "subnet-nextops"
    rg_name                   = "application"
    location_name                  = "South India"
    pip_name                  = "piptop"
    nic_ip_configuration_name = "nic2"
  }
}

vms = {
  vm1 = {
    name                = "nextop-linux-vm01"
    nic_name            = "nextopnic"
    vm_nsg_name         = "nextop-linux-nsg"
    resource_group_name = "application"
    location            = "South India"
    size                = "Standard_D2_v4"

    admin_username                  = "azureadmin"
    admin_password                  = "dark@123"
    disable_password_authentication = false
  }
}