resource "azurerm_public_ip" "my-public-ip" {
  name                    = "Public-ip-${var.name}"
  resource_group_name     = azurerm_resource_group.rg.name
  location                = azurerm_resource_group.rg.location
  allocation_method       = "Dynamic"
  idle_timeout_in_minutes = 30
}

resource "azurerm_network_interface" "mynetworkinterface" {
  name                = "network-interface-${var.name}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "internal-${var.name}"
    subnet_id                     = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.my-public-ip.id
  }
}

resource "azurerm_linux_virtual_machine" "myvmlinuxvm1" {
  name                = "vm-${var.name}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  size                = var.my_virtual_machine_size

  network_interface_ids = [
    azurerm_network_interface.mynetworkinterface.id,
  ]

  computer_name                   = "vm-${var.name}"
  admin_username                  = "chicano"
  admin_password                  = var.my_virtual_machine_password
  disable_password_authentication = false

  os_disk {
    name                 = "vmdisk-${var.name}"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  provisioner "remote-exec" {
    inline = [
      "sudo apt-get update -y",
      "sudo apt-get install apache2 -y",
      "git clone https://github.com/seu-repositorio/exemplo.git"
    ]
  }
}
