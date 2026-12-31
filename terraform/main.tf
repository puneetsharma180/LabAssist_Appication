# Existing trainer-assigned Resource Group
data "azurerm_resource_group" "labassist" {
  name = var.resource_group_name
}

# Virtual Network
resource "azurerm_virtual_network" "labassist" {
  name                = "labassist-puneet-vnet"
  address_space       = ["10.50.0.0/16"]
  location            = var.location
  resource_group_name = data.azurerm_resource_group.labassist.name
  tags                = var.tags
}

# Subnet
resource "azurerm_subnet" "labassist" {
  name                 = "labassist-puneet-subnet"
  resource_group_name  = data.azurerm_resource_group.labassist.name
  virtual_network_name = azurerm_virtual_network.labassist.name
  address_prefixes     = ["10.50.1.0/24"]
}

# Network Security Group
resource "azurerm_network_security_group" "labassist" {
  name                = "labassist-puneet-nsg"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.labassist.name
  tags                = var.tags

  security_rule {
    name                       = "AllowApprovedSSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = var.admin_cidr
    destination_address_prefix = "*"
  }
  security_rule {
    name                       = "AllowHTTP"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}


# Associate NSG with Subnet
resource "azurerm_subnet_network_security_group_association" "labassist" {
  subnet_id                 = azurerm_subnet.labassist.id
  network_security_group_id = azurerm_network_security_group.labassist.id
}

# Standard Public IP
resource "azurerm_public_ip" "labassist" {
  name                = "labassist-puneet-ip"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.labassist.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

# Network Interface
resource "azurerm_network_interface" "labassist" {
  name                = "labassist-puneet-nic"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.labassist.name
  tags                = var.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.labassist.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.labassist.id
  }
}

# Ubuntu Linux Virtual Machine
resource "azurerm_linux_virtual_machine" "labassist" {
  name                = var.vm_name
  resource_group_name = data.azurerm_resource_group.labassist.name
  location            = var.location
  size                = var.vm_size

  admin_username                  = var.admin_username
  disable_password_authentication = true

  network_interface_ids = [
    azurerm_network_interface.labassist.id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  identity {
    type         = "UserAssigned"
    identity_ids = [var.managed_identity_id]
  }

  tags = var.tags
}
