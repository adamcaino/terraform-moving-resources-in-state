# Move resources from one symbollic name to another in the same state file
# Move a single resource type
moved {
  from = azurerm_resource_group.resource_group_1
  to   = azurerm_resource_group.rg
}

# Move resources created with loops
# Loop type: "count"
# Use the count index to map the resources
moved {
  from = azurerm_resource_group.resource_groups_count[0]
  to   = azurerm_resource_group.rg_count[0]
}

moved {
  from = azurerm_resource_group.resource_groups_count[1]
  to   = azurerm_resource_group.rg_count[1]
}

# Loop type: "for_each"
# Use the keys of the for_each set to map the resources
moved {
  from = azurerm_resource_group.resource_groups_for_each["1"]
  to   = azurerm_resource_group.rg_for_each["1"]
}

moved {
  from = azurerm_resource_group.resource_groups_for_each["2"]
  to   = azurerm_resource_group.rg_for_each["2"]
}

# Move a module
moved {
  from = module.virtual_network.azurerm_virtual_network.this
  to   = module.vnet.azurerm_virtual_network.this
}

# Move a looped module
# Loop type: "count"
# Use the count index to map the resources similar to resource blocks
moved {
  from = module.virtual_networks_count[0].azurerm_virtual_network.this
  to   = module.vnet_count[0].azurerm_virtual_network.this
}

moved {
  from = module.virtual_networks_count[1].azurerm_virtual_network.this
  to   = module.vnet_count[1].azurerm_virtual_network.this
}

# Loop type: "for_each"
# Use the keys of the for_each set to map the resources similar to resource blocks
moved {
  from = module.virtual_networks_for_each["1"].azurerm_virtual_network.this
  to   = module.vnet_for_each["1"].azurerm_virtual_network.this
}

moved {
  from = module.virtual_networks_for_each["2"].azurerm_virtual_network.this
  to   = module.vnet_for_each["2"].azurerm_virtual_network.this
}
