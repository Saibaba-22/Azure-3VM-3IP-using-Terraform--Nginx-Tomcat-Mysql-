#resource group 
resource "azurerm_resource_group" "rg1" {
    name = var.rg1_name
    location = var.rg1_loc
}

# virtual network1
resource "azurerm_virtual_network" "Vnet1" {
  name                = var.Vnet1_name
  location            = var.Vnet1_loc
  resource_group_name = azurerm_resource_group.rg1.name
  address_space       = var.Vnet1_ip
  depends_on = [ azurerm_resource_group.rg1 ]
}

# virtual network 2
resource "azurerm_virtual_network" "Vnet2" {
  name                = var.Vnet2_name
  location            = var.Vnet2_loc
  resource_group_name = azurerm_resource_group.rg1.name
  address_space       = var.Vnet2_ip
    depends_on = [ azurerm_resource_group.rg1 ]
}

#subnet1
resource "azurerm_subnet" "sub1" {
  name                 = var.sub1_name
  resource_group_name  = azurerm_resource_group.rg1.name
  virtual_network_name = azurerm_virtual_network.Vnet1.name
  address_prefixes     = var.sub1_ip
  depends_on = [ azurerm_virtual_network.Vnet1 ]
}

#subnet2
resource "azurerm_subnet" "sub2" {
  name                 = var.sub2_name
  resource_group_name  = azurerm_resource_group.rg1.name
  virtual_network_name = azurerm_virtual_network.Vnet2.name
  address_prefixes     = var.sub2_ip
  depends_on = [ azurerm_virtual_network.Vnet2 ]
}

#subnet3
resource "azurerm_subnet" "sub3" {
  name                 = var.sub3_name 
  resource_group_name  = azurerm_resource_group.rg1.name
  virtual_network_name = azurerm_virtual_network.Vnet2.name
  address_prefixes     = var.sub3_ip
  depends_on = [ azurerm_virtual_network.Vnet2 ]
}

#Virtual network peering 1 to 2
resource "azurerm_virtual_network_peering" "Vnetpeer1to2" {
  name                      = "vnetpeer1to2"
  resource_group_name       = azurerm_resource_group.rg1.name
  virtual_network_name      = azurerm_virtual_network.Vnet1.name
  remote_virtual_network_id = azurerm_virtual_network.Vnet2.id
}

#Virtual networking peering 2 to 1
resource "azurerm_virtual_network_peering" "example-1" {
  name                      = "vnetpeer2to1"
  resource_group_name       = azurerm_resource_group.rg1.name
  virtual_network_name      = azurerm_virtual_network.Vnet2.name
  remote_virtual_network_id = azurerm_virtual_network.Vnet1.id
}