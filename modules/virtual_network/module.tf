resource "azurerm_virtual_network" "this" {
  name                = "vnet-${var.name}-${var.environment}-${var.location.short}-${var.instance}"
  resource_group_name = var.resource_group_name
  location            = var.location.name

  address_space = var.address_space
}
