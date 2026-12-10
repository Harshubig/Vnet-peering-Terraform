# This is my resource group
resource "azurerm_resource_group" "rg" {
  name     = "varshu"
  location = "eastus"
}

// This is my virtual network 1

resource "azurerm_virtual_network" "vnet" {
  name                = "vnettest1"
  location            = "eastus"
  resource_group_name = "varshu"
  address_space       = ["10.0.0.0/16"]

 
}
// This is my subnet 1

resource "azurerm_subnet" "subnetA" {
  name                 = "subnet1"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.0.1.0/24"]



depends_on = [azurerm_resource_group.rg,azurerm_virtual_network.vnet]
}




// This is my virtual network 2

resource "azurerm_virtual_network" "vnet2" {
  name                = "vnettest2"
  location            = "eastus"
  resource_group_name = "varshu"
  address_space       = ["192.168.0.0/16"]

 
}
// This is my subnet 2

resource "azurerm_subnet" "subnetB" {
  name                 = "subnet2"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet2.name
  address_prefixes     = ["192.168.1.0/24"]

depends_on = [azurerm_resource_group.rg,azurerm_virtual_network.vnet2]

}

// vnet peering

resource "azurerm_virtual_network_peering" "example-1" {
  name                      = "peer1to2"
  resource_group_name       = "varshu"
  virtual_network_name      = azurerm_virtual_network.vnet.name
  remote_virtual_network_id = azurerm_virtual_network.vnet2.id
}

resource "azurerm_virtual_network_peering" "example-2" {
  name                      = "peer2to1"
  resource_group_name       = "varshu"
  virtual_network_name      = azurerm_virtual_network.vnet2.name
  remote_virtual_network_id = azurerm_virtual_network.vnet.id


depends_on = [azurerm_virtual_network.vnet,azurerm_virtual_network.vnet2]

}