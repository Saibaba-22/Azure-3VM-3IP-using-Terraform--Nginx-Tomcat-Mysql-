resource "azurerm_windows_virtual_machine" "vm2" {
#vm basic 
  name                = var.vm2_name
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.Vnet2.location
  size                = "Standard_D2ls_v5"
  network_interface_ids = [azurerm_network_interface.nic2.id]

# VM size 
  os_disk {
    name = var.vm2_osdisk2
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

# OS 
source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-Datacenter"
    version   = "latest"
  }

# authentication 
  computer_name = "hostname2"
  admin_username      = var.username2
  admin_password = var.password2 

}