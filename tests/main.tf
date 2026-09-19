resource "azurerm_resource_group" "test" {
  name     = "rg-linux-vm-test"
  location = "eastus2"
}

resource "azurerm_virtual_network" "test" {
  name                = "vnet-linux-vm-test"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.test.location
  resource_group_name = azurerm_resource_group.test.name
}

resource "azurerm_subnet" "test" {
  name                 = "snet-linux-vm-test"
  resource_group_name  = azurerm_resource_group.test.name
  virtual_network_name = azurerm_virtual_network.test.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_network_interface" "test" {
  name                = "nic-linux-vm-test"
  location            = azurerm_resource_group.test.location
  resource_group_name = azurerm_resource_group.test.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.test.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "tls_private_key" "test" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

module "test" {
  source = "../"

  name                = "vm-linux-test"
  resource_group_name = azurerm_resource_group.test.name
  location            = azurerm_resource_group.test.location

  admin_ssh_public_key  = tls_private_key.test.public_key_openssh
  network_interface_ids = [azurerm_network_interface.test.id]

  size = "Standard_D2s_v3"

  source_image_reference = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  os_disk_size_gb = 30
  os_disk_type    = "Premium_LRS"

  enable_boot_diagnostics    = true
  enable_azure_monitor_agent = false

  tags = {
    Environment = "test"
    Terraform   = "true"
  }
}
