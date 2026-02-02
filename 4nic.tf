# nic card 
resource "azurerm_network_interface" "nic1" {
    name = var.nic1_name
    location = azurerm_virtual_network.Vnet1.location
    resource_group_name = azurerm_resource_group.rg1.name

    ip_configuration {
      name = "internal"
      subnet_id = azurerm_subnet.sub1.id
      private_ip_address_allocation = "Dynamic" 

      # for allocating public ip to nic card 
      public_ip_address_id = azurerm_public_ip.pip1.id
    }
}

# nic card 
resource "azurerm_network_interface" "nic2" {
    name = var.nic2_name
    location = azurerm_virtual_network.Vnet2.location
    resource_group_name = azurerm_resource_group.rg1.name

    ip_configuration {
      name = "internal"
      subnet_id = azurerm_subnet.sub2.id
      private_ip_address_allocation = "Dynamic" 

      # for allocating public ip to nic card 
      public_ip_address_id = azurerm_public_ip.pip2.id
    }
}

# nic card 
resource "azurerm_network_interface" "nic3" {
    name = var.nic3_name
    location = azurerm_virtual_network.Vnet2.location
    resource_group_name = azurerm_resource_group.rg1.name

    ip_configuration {
      name = "internal"
      subnet_id = azurerm_subnet.sub3.id
      private_ip_address_allocation = "Dynamic" 

      # for allocating public ip to nic card 
      public_ip_address_id = azurerm_public_ip.pip3.id
    }
}
