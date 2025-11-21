
# data "azurerm_resource_group" "network_rg" {
#   name = "rg-demo-cpg02-01-demo"
# }

# data "azurerm_subnet" "network_subnet" {
#   name                 = "subnet-cpg02-01-demo"
#   virtual_network_name = "vnet-cpg02-01-demo"
#   resource_group_name  = "rg-demo-cpg02-01-demo"
# }

resource "azurerm_resource_group" "env_rg" {
  name     = var.rg_name
  location = var.location
}

resource "azurerm_virtual_network" "vnet_env" {
  name                = var.vnet_name
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.env_rg.location
  resource_group_name = azurerm_resource_group.env_rg.name
}

resource "azurerm_subnet" "sub_env" {
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.env_rg.name
  virtual_network_name = azurerm_virtual_network.vnet_env.name
  address_prefixes     = ["10.0.2.0/24"]
}


resource "azurerm_network_interface" "nic" {
  name                = var.nic_name
  location            = azurerm_resource_group.env_rg.location
  resource_group_name = azurerm_resource_group.env_rg.name
  tags                = var.tags

  ip_configuration {
    name                          = var.nic_name_ip_configuration
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = azurerm_subnet.sub_env.id
  }
}


resource "azurerm_windows_virtual_machine" "demo_vm" {
  name                  = var.demo_vm_name
  location              = azurerm_resource_group.env_rg.location
  resource_group_name   = azurerm_resource_group.env_rg.name
  size                  = var.demo_vm_size
  admin_username        = var.demo_vm_admin_username
  admin_password        = var.demo_vm_admin_password
  network_interface_ids = [azurerm_network_interface.nic.id]


  os_disk {
    name                 = "${var.demo_vm_name}-demo-os-disk"
    caching              = "ReadWrite"
    storage_account_type = var.demo_vm_storage_account_type
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }

}





