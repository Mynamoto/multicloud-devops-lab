network.tf

# 1. Rede Virtual (VNet) - O espaço de endereçamento privado
resource "azurerm_virtual_network" "lab_vnet" {
  name                = "vnet-devops-lab-weu"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.lab_rg.location
  resource_group_name = azurerm_resource_group.lab_rg.name

  tags = {
    Environment = "Laboratorio"
    ManagedBy   = "Terraform"
  }
}

# 2. Sub-rede (Subnet) - Segmento onde a VM será conectada
resource "azurerm_subnet" "lab_subnet" {
  name                 = "snet-k3s-weu"
  resource_group_name  = azurerm_resource_group.lab_rg.name
  virtual_network_name = azurerm_virtual_network.lab_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

# 3. Network Security Group (NSG) - O Firewall de Borda
resource "azurerm_network_security_group" "lab_nsg" {
  name                = "nsg-k3s-weu"
  location            = azurerm_resource_group.lab_rg.location
  resource_group_name = azurerm_resource_group.lab_rg.name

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

  security_rule {
    name                       = "Allow-HTTPS"
    priority                   = 120
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  tags = {
    Environment = "Laboratorio"
    ManagedBy   = "Terraform"
  }
}

# 4. Associação do Firewall (NSG) à Sub-rede
resource "azurerm_subnet_network_security_group_association" "lab_nsg_assoc" {
  subnet_id                 = azurerm_subnet.lab_subnet.id
  network_security_group_id = azurerm_network_security_group.lab_nsg.id
}