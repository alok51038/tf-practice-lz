rgs = {
  rg1 = {
    name     = "demo_rg1"
    location = "centralindia"
  }
  rg2 = {
    name     = "demo_rg3"
    location = "centralindia"
  }
}

vnets = {
  vnet = {
    name                = "demo_vnet"
    location            = "centralindia"
    resource_group_name = "demo_rg1"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    name                 = "demo_subnet1"
    resource_group_name  = "demo_rg1"
    virtual_network_name = "demo_vnet"
    address_prefixes     = ["10.0.0.0/24"]
  }
  subnet2 = {
    name                 = "demo_subnet2"
    resource_group_name  = "demo_rg1"
    virtual_network_name = "demo_vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

demo_PIPs = {
PIP1 = {
   name                = "demo_PIP1"
  resource_group_name = "demo_rg1"
  location            = "centralindia"
  allocation_method   = "Static"
}
PIP2 = {
   name                = "demo_PIP2"
  resource_group_name = "demo_rg1"
  location            = "centralindia"
  allocation_method   = "Static"
}
}

vms = {
  vm1 = {
  nic_name = "demo_nic1"
  nic_location = "centralindia"
  nic_rg_name = "demo_rg1"
  nic_subnet_name = "demo_subnet1"
  nic_vnet_name = "demo_vnet"
  nic_pip_name = "demo_PIP1"
  vm_name = "alok"
  vm_size = "Standard_D2s_v3"
  admin_username = "devopsinsider22"
  admin_password = "Abcd1234"
  computer_name = "Demo-computer1"
  }
  vm2 = {
  nic_name = "demo_nic2"
  nic_location = "centralindia"
  nic_rg_name = "demo_rg1"
  nic_subnet_name = "demo_subnet2"
  nic_vnet_name = "demo_vnet"
  nic_pip_name = "demo_PIP2"
  vm_name = "mansoor"
  vm_size = "Standard_D2s_v3"
  admin_username = "devopsinsider22"
  admin_password = "Abcd1234"
  computer_name = "Demo-computer2"
  }
}