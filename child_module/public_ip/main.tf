resource "azurerm_public_ip" "demo_PIPs" {
    for_each = var.demo_PIPs
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method
}