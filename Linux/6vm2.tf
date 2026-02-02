resource "azurerm_linux_virtual_machine" "vm2" {
#vm basic 
  name                = var.vm2_name
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_virtual_network.Vnet2.location
  size                = "Standard_D2s_v3"
  network_interface_ids = [azurerm_network_interface.nic2.id]

# VM size 
  os_disk {
    name = var.vm2_osdisk2
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

# OS 
  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

# authentication 
  computer_name = "hostname2"
  admin_username      = var.username2
  disable_password_authentication = false 
  admin_password = var.password2
}
