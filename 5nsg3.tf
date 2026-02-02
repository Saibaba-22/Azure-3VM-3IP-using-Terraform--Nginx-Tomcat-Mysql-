resource "azurerm_network_security_group" "nsg3" {
  name                = var.nsg3_name
  location            = azurerm_virtual_network.Vnet2.location
  resource_group_name = azurerm_resource_group.rg1.name

    security_rule {
    name                       = "allowmysqltotomcat"
    priority                   = 201
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "8080"
    destination_port_range     = "3306"
    source_address_prefix      = "10.2.1.4"
    destination_address_prefix = "10.2.2.4"
  }
}

resource "azurerm_subnet_network_security_group_association" "sub3attach" {
  subnet_id                 = azurerm_subnet.sub3.id
  network_security_group_id = azurerm_network_security_group.nsg3.id
}

/* 
  security_rule {
    name                       = "allowlogin"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

*/