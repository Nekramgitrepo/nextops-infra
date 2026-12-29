
data "azurerm_network_interface" "pipnextop" {
  for_each = var.vms

  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_network_security_group" "linux_nsg" {
  for_each = var.vms

  name                = each.value.vm_nsg_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
 

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
    security_rule {
    name                       = "Allow-HTTP"
    priority                   = 110
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }
}


resource "azurerm_network_interface_security_group_association" "linux_nsg_assoc" {
  for_each = var.vms

  network_interface_id = data.azurerm_network_interface.pipnextop[each.key].id

  network_security_group_id = azurerm_network_security_group.linux_nsg[each.key].id
}

# Create Linux Virtual Machines

resource "azurerm_linux_virtual_machine" "VM-Nextop" {
  for_each = var.vms

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size

  admin_username = each.value.admin_username
  admin_password = each.value.admin_password

  disable_password_authentication = false

  network_interface_ids = [
    data.azurerm_network_interface.pipnextop[each.key].id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

   custom_data = base64encode(<<-EOF
    #cloud-config

    package_update: true

    packages:
      - nginx

    runcmd:
      - systemctl enable nginx
      - systemctl start nginx
      - echo "<h1>Welcome to Nextop VM</h1>" > /var/www/html/index.html
  EOF
  )

  tags = {
    Environment = "Dev"
    ManagedBy   = "Terraform"
  }

  depends_on = [
    azurerm_network_interface_security_group_association.linux_nsg_assoc
  ]
}
