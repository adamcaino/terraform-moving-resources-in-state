# Create a resource group
resource "azurerm_resource_group" "resource_group_1" {
  name     = "rg-${var.workload_name}-${var.environment}-${var.location.short}-01"
  location = var.location.name
}

# Create multiple Resource Groups using count
resource "azurerm_resource_group" "resource_groups_count" {
  count = 2

  name     = "rg-${var.workload_name}-for-each-${var.environment}-${var.location.short}-${format("%02d", count.index + 1)}"
  location = var.location.name
}

# Create multiple Resource Groups in a loop
resource "azurerm_resource_group" "resource_groups_for_each" {
  for_each = toset(["1", "2"])

  name     = "rg-${var.workload_name}-count-${var.environment}-${var.location.short}-${format("%02d", each.value)}"
  location = var.location.name
}

# Create a Virtual Network from a module
module "virtual_network" {
  source = "../modules/virtual_network"

  name                = var.workload_name
  resource_group_name = azurerm_resource_group.resource_group_1.name
  location            = var.location

  address_space = [var.vnet_hub_address_space]
}

# Create multiple Virtual Networks from a looped module
module "virtual_networks_count" {
  source = "../modules/virtual_network"

  count = 2

  name                = "${var.workload_name}-count"
  resource_group_name = azurerm_resource_group.resource_groups_count[count.index].name
  location            = var.location
  instance            = format("%02d", count.index + 1)

  address_space = [var.vnet_hub_address_space]
}

# Create multiple Virtual Networks from a looped module
module "virtual_networks_for_each" {
  source = "../modules/virtual_network"

  for_each = toset(["1", "2"])

  name                = "${var.workload_name}-for-each"
  resource_group_name = azurerm_resource_group.resource_groups_for_each[each.value].name
  location            = var.location
  instance            = format("%02d", each.value)

  address_space = [var.vnet_hub_address_space]
}
