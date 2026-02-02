#public ip 
resource "azurerm_public_ip" "pip1" {
    name = var.pip1_name
    resource_group_name = azurerm_resource_group.rg1.name
    location = azurerm_virtual_network.Vnet1.location
    allocation_method = "Static"
    sku                 = "Standard"

    tags = {
        environment = " production "
    }
}

#public ip 
resource "azurerm_public_ip" "pip2" {
    name = var.pip2_name
    resource_group_name = azurerm_resource_group.rg1.name
    location = azurerm_virtual_network.Vnet2.location
    allocation_method = "Static"
    sku                 = "Standard"

    tags = {
        environment = " production "
    }
}

#public ip 
resource "azurerm_public_ip" "pip3" {
    name = var.pip3_name
    resource_group_name = azurerm_resource_group.rg1.name
    location = azurerm_virtual_network.Vnet2.location
    allocation_method = "Static"
    sku                 = "Standard"

    tags = {
        environment = " production "
    }
}

