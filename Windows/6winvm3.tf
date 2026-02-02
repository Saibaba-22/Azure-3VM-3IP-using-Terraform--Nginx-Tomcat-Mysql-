resource "azurerm_windows_virtual_machine" "vm3" {
#vm basic 
  name                = var.vm3_name
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.Vnet2.location
  size                = "Standard_D2ls_v5"
  network_interface_ids = [azurerm_network_interface.nic3.id]

# VM size 
  os_disk {
    name = var.vm3_osdisk3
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
  computer_name = "hostname3"
  admin_username      = var.username3
  admin_password = var.password3 

}