resource "azurerm_network_security_group" "nsg2" {
  name                = var.nsg2_name
  location            = azurerm_virtual_network.Vnet2.location
  resource_group_name = azurerm_resource_group.rg1.name

    security_rule {
    name                       = "allownginxtotomcat"
    priority                   = 201
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "80"
    destination_port_range     = "8080"
    source_address_prefix      = "10.1.1.4"
    destination_address_prefix = "10.2.1.4"
  }
    security_rule {
    name                       = "allowtomcattomysql"
    priority                   = 201
    direction                  = "Outbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "8080"
    destination_port_range     = "3306"
    source_address_prefix      = "10.2.1.4"
    destination_address_prefix = "10.2.2.4"
  }
}

resource "azurerm_subnet_network_security_group_association" "nsg2attach" {
  subnet_id                 = azurerm_subnet.sub2.id
  network_security_group_id = azurerm_network_security_group.nsg2.id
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
    destination_address_prefix = "10.2.1.4"
  }
*/